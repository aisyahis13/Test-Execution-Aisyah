package com.example.demo.controller;

import com.example.demo.dto.LaporanHarian;
import com.example.demo.model.User;
import com.example.demo.repository.UserRepository;
import com.example.demo.service.LaporanService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/laporan")
public class LaporanController {

    @Autowired
    private LaporanService laporanService;

    @Autowired
    private UserRepository userRepository;

    // ============================================================
    // GET LAPORAN TRANSAKSI - ADMIN ONLY
    // /api/laporan
    // /api/laporan?tokoId=6
    // /api/laporan?tanggal=2025-12-14
    // /api/laporan?tokoId=6&tanggal=2025-12-14
    // ============================================================
    @GetMapping
    public ResponseEntity<?> getLaporan(
            @RequestParam(required = false) Long tokoId,
            @RequestParam(required = false) String tanggal,
            Authentication authentication) {

        try {
            // ===============================
            // VALIDASI AUTH - ADMIN ONLY
            // ===============================
            if (authentication == null || !authentication.isAuthenticated()) {
                return ResponseEntity.status(401).body("User tidak terautentikasi");
            }

            String username = authentication.getName();
            User userLogin = userRepository.findByUsername(username)
                    .orElseThrow(() -> new RuntimeException("User tidak ditemukan"));

            if (!"ADMIN".equalsIgnoreCase(userLogin.getRole())) {
                return ResponseEntity.status(403).body("Hanya ADMIN yang dapat mengakses laporan");
            }

            // ===============================
            // Filter tanggal & toko
            // ===============================
            List<LaporanHarian> laporanList;
            boolean tanggalKosong = (tanggal == null || tanggal.trim().isEmpty());

            if (tokoId == null) {
                // Semua toko
                if (tanggalKosong) {
                    laporanList = laporanService.getSemuaLaporan();
                } else {
                    LocalDate filterTanggal = LocalDate.parse(tanggal.trim());
                    laporanList = laporanService.getSemuaLaporanByTanggal(filterTanggal);
                }
            } else {
                // Filter per toko
                if (tanggalKosong) {
                    laporanList = laporanService.getLaporanByToko(tokoId);
                } else {
                    LocalDate tanggalFilter = LocalDate.parse(tanggal.trim());
                    laporanList = laporanService.getLaporanByTokoAndTanggal(tokoId, tanggalFilter);
                }
            }

            return ResponseEntity.ok(laporanList);

        } catch (Exception e) {
            return ResponseEntity.badRequest().body("Error: " + e.getMessage());
        }
    }
}

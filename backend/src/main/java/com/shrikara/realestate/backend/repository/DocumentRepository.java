package com.shrikara.realestate.backend.repository;

import com.shrikara.realestate.backend.model.Document;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DocumentRepository extends JpaRepository<Document, Long> {
}

package com.shrikara.realestate.backend.repository;

import com.shrikara.realestate.backend.model.Property;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PropertyRepository extends JpaRepository<Property, Long> {
}

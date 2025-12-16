package com.shrikara.realestate.backend.repository;

import com.shrikara.realestate.backend.model.Project;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProjectRepository extends JpaRepository<Project, Long> {
}

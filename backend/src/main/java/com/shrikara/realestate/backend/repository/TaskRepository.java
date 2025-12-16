package com.shrikara.realestate.backend.repository;

import com.shrikara.realestate.backend.model.Task;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TaskRepository extends JpaRepository<Task, Long> {
}

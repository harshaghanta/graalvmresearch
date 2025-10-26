package com.sharshag.graalvmresearch.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.sharshag.graalvmresearch.entities.TestEntity;

public interface TestRepository extends JpaRepository<TestEntity, Long> {

}

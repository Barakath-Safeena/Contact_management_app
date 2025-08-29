//repository LeadRepository interface
package com.contactmanager.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.contactmanager.entity.Lead;

public interface LeadRepository extends JpaRepository<Lead, Long> {

}

//controller LeadController
package com.contactmanager.controller;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.contactmanager.entity.Lead;
import com.contactmanager.repository.LeadRepository;

import java.util.List;
@Controller
public class LeadController {
	@Autowired
    private LeadRepository leadRepo;

    // Show home page with list of contacts
    @GetMapping("/")
    public String viewHomePage(Model model) {
        List<Lead> leads = leadRepo.findAll();
        model.addAttribute("leads", leads);
        return "home"; // maps to /WEB-INF/jsps/home.jsp
    }

    // Show add form
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("lead", new Lead());
        return "add"; // maps to /WEB-INF/jsps/add.jsp
    }

    // Handle save
    @PostMapping("/save")
    public String saveLead(@ModelAttribute("lead") Lead lead) {
        leadRepo.save(lead);
        return "redirect:/";
    }

    // Delete
    @GetMapping("/delete/{id}")
    public String deleteLead(@PathVariable("id") Long id) {
        leadRepo.deleteById(id);
        return "redirect:/";
    }

    // Show update form
    @GetMapping("/update/{id}")
    public String showUpdateForm(@PathVariable("id") Long id, Model model) {
        Lead lead = leadRepo.findById(id).orElse(null);
        model.addAttribute("lead", lead);
        return "update"; // maps to /WEB-INF/jsps/update.jsp
    }

    // Handle update save
    @PostMapping("/update")
    public String updateLead(@ModelAttribute("lead") Lead lead) {
        leadRepo.save(lead);
        return "redirect:/";
    }
}

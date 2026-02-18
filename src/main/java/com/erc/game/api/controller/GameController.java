package com.erc.game.api.controller;

import com.erc.game.api.model.Customer;
import com.erc.game.api.repository.CustomerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/game")
public class GameController {
    @Autowired
    private CustomerRepository customerRepo;

    @GetMapping("/hello")
    public String hello() {
        return "Hello, World!";
    }

    @GetMapping("/users")
    public List<Customer> listAll() {
        return customerRepo.findAll();
    }
}

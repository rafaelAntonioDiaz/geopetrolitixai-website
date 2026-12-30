package com.geopetrolitixai.geopetrolitixaiwebsite.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageController {

    @GetMapping("/")
    public String root() { return "redirect:/home"; }

    @GetMapping("/home")
    public String home() { return "home"; }

    @GetMapping("/en/home")
    public String homeEn() { return "en-home"; }

    @GetMapping("/tecnologia")
    public String tecnologia() {
        return "tecnologia";
    }

    @GetMapping("/en/technology")
    public String technologyEn() { return "en-technology"; }

    @GetMapping("/contacto")
    public String contacto() { return "contacto"; }

    @GetMapping("/en/contact")
    public String contactEn() { return "en-contact"; }

    @GetMapping("/entrenamiento")
    public String entrenamiento()  { return "entrenamiento"; }

    @GetMapping("/en/training")
    public String trainingEn()  { return "en-training"; }

    @GetMapping("/recursos")
    public String recursos() { return "recursos"; }

    @GetMapping("/en/resources")
    public String resourcesEn() { return "en-resources"; }

    @GetMapping("/nosotros")
    public String nosotros()     { return "nosotros"; }

    @GetMapping("/en/about")
    public String aboutEn()     { return "en-about"; }
}

package sio.tp6.entities;

import jakarta.persistence.*;

import java.util.LinkedHashSet;
import java.util.Set;

@Entity
@Table(name = "pigiste", schema = "bddMagazine")
public class Pigiste {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idPigiste", nullable = false)
    private Integer id;

    @Column(name = "nomPigiste", nullable = false, length = 100)
    private String nomPigiste;

    @Column(name = "prixPage", nullable = false)
    private Double prixPage;

    @OneToMany(mappedBy = "numPig")
    private Set<Article> articles = new LinkedHashSet<>();

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getNomPigiste() {
        return nomPigiste;
    }

    public void setNomPigiste(String nomPigiste) {
        this.nomPigiste = nomPigiste;
    }

    public Double getPrixPage() {
        return prixPage;
    }

    public void setPrixPage(Double prixPage) {
        this.prixPage = prixPage;
    }

    public Set<Article> getArticles() {
        return articles;
    }

    public void setArticles(Set<Article> articles) {
        this.articles = articles;
    }

}
package sio.tp6.entities;

import jakarta.persistence.*;

@Entity
@Table(name = "article", schema = "bddMagazine")
public class Article {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "idArticle", nullable = false)
    private Integer id;

    @Column(name = "titreArticle", nullable = false, length = 100)
    private String titreArticle;

    @Column(name = "nbPages", nullable = false)
    private Integer nbPages;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "numPig", nullable = false)
    private Pigiste numPig;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "numMag", nullable = false)
    private Magazine numMag;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getTitreArticle() {
        return titreArticle;
    }

    public void setTitreArticle(String titreArticle) {
        this.titreArticle = titreArticle;
    }

    public Integer getNbPages() {
        return nbPages;
    }

    public void setNbPages(Integer nbPages) {
        this.nbPages = nbPages;
    }

    public Pigiste getNumPig() {
        return numPig;
    }

    public void setNumPig(Pigiste numPig) {
        this.numPig = numPig;
    }

    public Magazine getNumMag() {
        return numMag;
    }

    public void setNumMag(Magazine numMag) {
        this.numMag = numMag;
    }

}
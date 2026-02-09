package sio.tp6.entities;

import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;

@Entity
@Table(name = "posseder", schema = "bddMagazine")
public class Posseder {
    @EmbeddedId
    private PossederId id;

    public PossederId getId() {
        return id;
    }

    public void setId(PossederId id) {
        this.id = id;
    }

    //TODO [Reverse Engineering] generate columns from DB
}
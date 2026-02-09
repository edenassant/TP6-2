package sio.tp6.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import sio.tp6.entities.Specialite;

import java.util.List;

@Repository
public interface SpecialiteRepository extends JpaRepository<Specialite,Integer>
{
    @Query
            ("SELECT s.nomSpe, " +
                    "count(*) from Specialite s " +
                    "inner join Posseder p on s.id = p.id.numSpe" + " group by s.nomSpe")

    List<Object[]> nbrPigistesbySpecialite();

}

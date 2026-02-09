package sio.tp6.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import sio.tp6.entities.Pigiste;

import java.util.List;

@Repository
public interface PigisteRepository extends JpaRepository<Pigiste, Integer>
{

}

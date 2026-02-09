package sio.tp6.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import sio.tp6.entities.Article;

import java.util.HashMap;
import java.util.List;

@Repository
public interface ArticleRepository extends JpaRepository<Article,Integer>
{
    @Query("select m.nomMag, " +
            "count(*) from Magazine m " +
            "inner join Article a on m.id = a.numMag.id " +
            "group by m.nomMag")
    List<Object[]> countArticlesByMagazine();



    @Query("select m.nomMag,p.nomPigiste " +",count(*) from Magazine m " +
            "inner join Article a on m.id = a.numMag.id " +
            "inner join Pigiste p on a.numPig.id = p.id" +
            " group by m.nomMag, p.nomPigiste")



    List<Object[]> countArticlesByMagazineandPigiste();



}

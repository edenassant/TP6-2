package sio.tp6.controllers;

import javafx.event.Event;
import javafx.fxml.FXML;
import javafx.fxml.Initializable;
import javafx.scene.chart.BarChart;
import javafx.scene.chart.LineChart;
import javafx.scene.chart.PieChart;
import javafx.scene.chart.XYChart;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.layout.AnchorPane;
import org.springframework.stereotype.Component;
import sio.tp6.repositories.ArticleRepository;
import sio.tp6.repositories.SpecialiteRepository;

import java.net.URL;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.ResourceBundle;

@Component
public class TP6Controller implements Initializable {



     XYChart.Series serie1 ;
    SpecialiteRepository specialiteRepository;
    ArticleRepository articleRepository;
    List<Object[]>datas;
    @FXML
    private Button cmdGraph1;
    @FXML
    private Button cmdGraph2;
    @FXML
    private Button cmdGraph3;
    @FXML
    private Button cmdGraph4;
    @FXML
    private AnchorPane apGraph1;
    @FXML
    private AnchorPane apGraph2;
    @FXML
    private AnchorPane apGraph3;
    @FXML
    private AnchorPane apGraph4;
    @FXML
    private Label lblTitre;
    @FXML
    private LineChart graph1;
    @FXML
    private PieChart graph2;
    @FXML
    private BarChart graph3;
    @FXML
    private BarChart graph4;

    public TP6Controller(ArticleRepository articleRepository, SpecialiteRepository specialiteRepository) {
        this.articleRepository = articleRepository;
        this.specialiteRepository = specialiteRepository;

    }

    @Override
    public void initialize(URL url, ResourceBundle resourceBundle) {
        lblTitre.setText("TP6 : Graphique n°1");
        apGraph1.toFront();
        Graphique1();
    }

    @FXML
    public void menuClicked(Event event)  {
        if(event.getSource() == cmdGraph1)
        {
            lblTitre.setText("TP6 : Graphique n°1");
            apGraph1.toFront();
            Graphique1();
        }
        if(event.getSource() == cmdGraph2)
        {
            lblTitre.setText("TP6 : Graphique n°2");
            apGraph2.toFront();

            datas = specialiteRepository.nbrPigistesbySpecialite();
            graph2.getData().clear();
            for (int i=0;i<datas.size();i++)
            {
                graph2.getData().add(new PieChart.Data(datas.get(i)[0].toString(),Double.parseDouble(datas.get(i)[1].toString())));
            }


        }
        if(event.getSource() == cmdGraph3)
        {
            lblTitre.setText("TP6 : Graphique n°3");
            apGraph3.toFront();


            datas= articleRepository.countArticlesByMagazineandPigiste();
            HashMap<String , ArrayList<Object>> map = new HashMap<>();

            for(Object[] o : datas) {
                String nomMagazine = o[0].toString();
                String pigiste = o[1].toString();
                String article = o[2].toString();
                //si ya aps la cle je crees on arralist ete je vai slajouter
                if (!map.containsKey(nomMagazine)) {
                    map.put(nomMagazine, new ArrayList<>());
                }
                map.get(nomMagazine).add(pigiste);
                map.get(nomMagazine).add(article);
            }

            //creer el graphique

            for(String nomMagazine :map.keySet())
            {
                serie1 = new XYChart.Series<>();
                serie1.setName(nomMagazine);


                for(int i = 0 ; i<=map.get(nomMagazine).size();i+=2){
                    serie1.getData().add(new XYChart.Data(map.get(nomMagazine).get(i).toString(),Double.parseDouble(map.get(nomMagazine).get(i+1).toString())) {
                    })
                }
            }

        }
        if(event.getSource() == cmdGraph4)
        {
            lblTitre.setText("TP6 : Graphique n°4");
            apGraph4.toFront();



        }
    }

    public void Graphique1()
    {
        List<Object[]> datas = articleRepository.countArticlesByMagazine();
        
       XYChart.Series<String, Number> series = new XYChart.Series<>();
      series.setName("Articles par Magazine");

        for (Object[] row : datas) {
            String magazineName = (String) row[0];
            Long count = (Long) row[1];
            series.getData().add(new XYChart.Data<>(magazineName, count));
        }
        
        graph1.getData().clear();
        graph1.getData().add(series);
    }



}
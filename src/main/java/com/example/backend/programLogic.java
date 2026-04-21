package com.example.backend;

import entity.Userlist;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import java.util.List;
import java.util.logging.*;

/**
 * @author Cesar Marquez
 * @since April 26, 2026
 * @version 4.0
 * CEN 4802C Software Integration, Configuration and Testing.
 * This will have the To-Do-List logic and sql query, and will be used logging
 */
public class programLogic {

    //help access my database UserList
    EntityManagerFactory  EntityManagerFactory = Persistence.createEntityManagerFactory("default");

    //Program Logger
    Logger logger = Logger.getLogger(programLogic.class.getName());

    /**
     * this method will add to the to do list
     * @param item, gets the item from the jsp(web page)
     * update: query was added, servlet communicatio updates
     * @return nothing
     */
    public void add(String item){

        EntityManager EntityManager = EntityManagerFactory.createEntityManager();
        String newItem = item;

        //adding time
        long timerStart = System.currentTimeMillis();
        long timerEnd;
        long totalTime;

        //adding logger
        logger.info("The user ATTEMPT to add: " + newItem +  " to the database");

        try{
            //inserting into the database
            //start a transaction
            EntityManager.getTransaction().begin();

            //create an object to insert to my database
            Userlist insertInto = new Userlist();
            insertInto.setItem(newItem);

            //inserting the user object into the userList
            EntityManager.persist(insertInto);

            //commit the transaction meaning add to the database
            EntityManager.getTransaction().commit();

            //adding logger & timer
            timerEnd = System.currentTimeMillis();
            totalTime = timerEnd - timerStart;
            logger.info(newItem +  " was SUCCESSFULLY added to the database" );
            logger.info("Total time : " + totalTime + "ms") ;

            //close the database connection
            EntityManager.close();
        }
        catch (Exception e){
            logger.severe(newItem +  " FAIL to be added to the database, error message: " + e.getMessage());
        }



    }

    /**
     * this method will delete to the to do list
     * @param id, gets the item id from the jsp(web page)
     * update: query was added, servlet communication
     * @return nothing
     */
    public void delete(int id){

       EntityManager EntityManager = EntityManagerFactory.createEntityManager();
       String sqlQuery ="DELETE FROM Userlist WHERE id = :id";


        int userDelete = id;

        //adding time
        long timerStart = System.currentTimeMillis();
        long timerEnd;
        long totalTime;

        //adding logger
        logger.info("The user ATTEMPT to delete the item with the id: " + userDelete+  " to the database");

        try{
            //start a transaction
            EntityManager.getTransaction().begin();

            EntityManager.createQuery(sqlQuery).setParameter("id", userDelete).executeUpdate();

            EntityManager.getTransaction().commit();

            //adding logger & timer
            timerEnd = System.currentTimeMillis();
            totalTime = timerEnd - timerStart;
            logger.info("Item id: " + userDelete +  " was SUCCESSFULLY delete to the database" );
            logger.info("Total time : " + totalTime + "ms") ;
        }
        catch (Exception e){
            logger.severe("Item id: " + userDelete +  " FAIL to be deleted from the database, error message: " + e.getMessage());
        }

    }

    /**
     * this method will display the to do list
     * update:  query was added, servlet communicatio updates
     * @return the data list
     */
    public List<Userlist> view(){

        EntityManager EntityManager = EntityManagerFactory.createEntityManager();
        String sqlQuery ="SELECT a FROM Userlist a";

        //adding time
        long timerStart = System.currentTimeMillis();
        long timerEnd;
        long totalTime;

        //adding logger
       logger.info("The user ATTEMPT to view the database");

        try{

            List<Userlist> showList = EntityManager.createQuery(sqlQuery, Userlist.class).getResultList();


            //adding logger & timer
            timerEnd = System.currentTimeMillis();
            totalTime = timerEnd - timerStart;
            logger.info("View query was SUCCESSFULLY " );
            logger.info("Total time : " + totalTime + "ms") ;

            return showList;

        }
        catch (Exception e){
            logger.severe("FAIL to showcase the database, error message: " + e.getMessage());
            return null;
        }

    }

}


package com.ips.daoimpl;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import javax.transaction.Transactional;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;
import com.ips.dao.EventDao;
import com.ips.pojo.Event;

@Component
public class EventDaoImpl implements EventDao {

    @Autowired
    private HibernateTemplate hTemplate;
    
    
    @Autowired
	public void sethTemplate(HibernateTemplate hTemplate) {
		this.hTemplate = hTemplate;
	}
    
    @Autowired
    private SessionFactory sf;
    
    @Override
    @Transactional
    public boolean addEvent(Event e) {
        try {
            hTemplate.save(e);
            return true;
        } catch(Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }


    
    @Override
    @Transactional
    public boolean updateEvent(Event e) {
        try {
            Event existing = hTemplate.get(Event.class, e.getId()); // DB se record fetch karo
            if(existing != null) {
                existing.setTitle(e.getTitle());
                existing.setDescription(e.getDescription());
                existing.setDate(e.getDate());
                existing.setTime(e.getTime());
                existing.setLocation(e.getLocation());
                existing.setPrice(e.getPrice());
                existing.setSponsor(e.getSponsor());
                existing.setCategory(e.getCategory());
                hTemplate.update(existing); // ab update karo
                return true;
            }
            return false;
        } catch(Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }

    @Override
    @Transactional
    public boolean deleteEvent(Event e) {
        try {
            Event existing = hTemplate.get(Event.class, e.getId()); // pehle DB se laao
            if(existing != null) {
                hTemplate.delete(existing); // attached object delete hoga
                return true;
            }
            return false;
        } catch(Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }




    @Override
    public List<Event> searchEvents(String keyword) {
        try {
            return hTemplate.execute(session -> session.createQuery(
                "from Event where " +
                "cast(id as string) like :kw or " +
                "title like :kw or " +
                "description like :kw or " +
                "location like :kw or " +
                "sponsor like :kw or " +
                "category like :kw", Event.class)
                .setParameter("kw", "%" + keyword + "%")
                .list());
        }
        catch(Exception ex) 
        { ex.printStackTrace(); 
        
        return List.of();
        }
    }
    
    @SuppressWarnings("deprecation")
    @Override
    public List<Event> getAllEvents() {
        try {
            List<Event> events = (List<Event>) hTemplate.find("from Event");
            return events != null ? events : new ArrayList<>();
        } catch(Exception ex) {
            ex.printStackTrace();
            return new ArrayList<>();
        }
    }


	@Override
	@Transactional
	public int getTotalEvents() {
		 Long count = (Long) sf.getCurrentSession()
                 .createQuery("select count(e.id) from Event e")
                 .uniqueResult();
    return count.intValue();
	}   

}
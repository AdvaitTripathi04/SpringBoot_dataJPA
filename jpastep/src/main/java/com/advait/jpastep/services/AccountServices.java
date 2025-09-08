package com.advait.jpastep.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;

import com.advait.jpastep.entites.Account;
import com.advait.jpastep.repositries.AccountRepository;

@Service
public class AccountServices {

    @Autowired
    private AccountRepository accRepo;

    public String addnewAccount(Account obj) {
        try {
            accRepo.save(obj);
            return "success";
        } catch (Exception e) {
            return "fail";
        }
    }

    public String deleteAccount(int accno) {
        Account obj = accRepo.findByAccno(accno);
        if (obj != null) {
            System.out.println(obj.getAccnm());
            System.out.println(obj.getBalance());
            accRepo.delete(obj);
            return "success";
        } else {
            System.out.println("Not Found");
            return "fail";
        }
    }

    public String depoAmount(int accno, float amt) {
        Account obj = accRepo.findByAccno(accno);
        if (obj != null) {
            System.out.println("Old Balance: " + obj.getBalance());
            obj.setBalance(obj.getBalance() + amt);
            System.out.println("New Balance: " + obj.getBalance());
            accRepo.save(obj);
            return "success";
        } else {
            return "fail";
        }
    }
    public Account searchOnNumber(int accno)
    {
    	
    	     Account obj =accRepo.findByAccno(accno);
    	     if(obj==null)
    	     {
    	    	 obj = new Account();
    	    	 obj.setAccno(accno);
    	    	 obj.setAccnm("Not Found");
    	    	 obj.setAcctype("NA");
    	    	 obj.setBalance(0);
    	     }
    	     return obj;
    }
    
    public List<Account> getAllAccounts() 
    {
   List<Account> list = 	accRepo.findAll();
  
   return list;
    }
    
    public String withdrawAmount(int accno,float amt)
    {
        Account obj = accRepo.findByAccno(accno);
        if (obj != null) {
            System.out.println("Old Balance: " + obj.getBalance());
            obj.setBalance(obj.getBalance() - amt);
            System.out.println("New Balance: " + obj.getBalance());
            accRepo.save(obj);
            
            return "success";
        } else {
            return "fail";
        }
    }
    
    public String transferMoney(int SenderAccno,int ReciverAccno ,float amount,Model m)
    {
    	  Account Sender = accRepo.findByAccno(SenderAccno);
    	  Account Reciver = accRepo.findByAccno(ReciverAccno);
    	  
    	  if (Sender == null || Reciver == null) {
    	        return "fail"; 
    	    }

    	    if (Sender.getBalance() < amount) {
    	        return "insufficient"; 
    	    }

    	    // पैसे ट्रांसफर करना
    	    Sender.setBalance(Sender.getBalance() - amount);
    	    Reciver.setBalance(Reciver.getBalance() + amount);

    	    accRepo.save(Sender);
    	    accRepo.save(Reciver);

    	    return "success";
    }
    
    
    
    
    
    
    
    
    
}

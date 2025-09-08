package com.advait.jpastep;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.advait.jpastep.entites.Account;
import com.advait.jpastep.services.AccountServices;



@Controller
public class JPAController
{
	@Autowired
	private AccountServices accServ;
	@GetMapping("/")
	public String homepage() {
		return "index.jsp";
	}
	@PostMapping("/addac")
	public String addAccount(Account obj,Model m) {
		 String status=accServ.addnewAccount(obj);
		 m.addAttribute("status",status);
		 m.addAttribute("msg","Adding New Account");
		 return "ActivityStatus.jsp";
		
	}
	@GetMapping("/close")
	
		public String close()
		{
		
			return "closeAccount.html";
		}
	@PostMapping("/closeacc")
		public String closeacc(int accno,Model m)
		{
		String status;
		 status=accServ.deleteAccount(accno);
		 m.addAttribute("msg","Closing Account");
		m.addAttribute("status" ,status);
		
		return"ActivityStatus.jsp"; 
		}
	@GetMapping("/deposit")
	public String deposit() 
	{
	
		return "DepositForm.html";
		
	}
	
	@PostMapping("/depoamt")
	public String depositeAmount(int accno,float amount,Model m)
	{
		String stat=accServ.depoAmount(accno, amount);
		m.addAttribute("status",stat);
		m.addAttribute("msg","Deposite Amount");
		return "ActivityStatus.jsp";
		
	}
	
	@GetMapping("/search")
	public String search()
	{
		return "Search.html";
		
	}
	@PostMapping("/searchno")
	public String searchNumber(int accno ,Model m)
	{
		Account obj = accServ.searchOnNumber(accno);
		m.addAttribute("data",obj);
		return "SearchNumber.jsp";
	}
	
	@GetMapping("/report")
	public String report(Model m)
	{

		List<Account> list =accServ.getAllAccounts();
		m.addAttribute("acclist",list);
		return "Report.jsp";
	}
	
	@GetMapping("/withdraw")
	public String withdraw()
	{
		return "Withdraw.html";
	}
	
	@PostMapping("/withdrawamt")
	
	public String withdrawAmount(int accno,float amount,Model m) 
	{
		m.addAttribute("msg","Withdraw Amount");
		return "ActivityStatus.jsp";
		
	}
	
	@GetMapping("/transfer")
	public String transfer()
	{
		return "Transfer.html";
	}
	
	@PostMapping("/transfermoney")
	public String tranferMoney(int SenderAccno,int ReciverAccno ,float amount,Model m)
	{
		m.addAttribute("msg","Transfer Money");
		return "ActivityStatus.jsp";
	}

}

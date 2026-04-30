using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Xml.Linq;

namespace DAL
{
    public class DClass
    {
        public void Insert(string name, int age, string email, string pw, string cpw, string phno)
        {
           SqlConnection con=new SqlConnection("Data Source=DESKTOP-UA0O1ET\\SQLEXPRESS;Initial Catalog=ADODotNetDB;Integrated Security=true;");
            con.Open();
            SqlCommand cmd = new SqlCommand("Insert into regestration values('"+name+ "','"+age+"','"+email+"','"+pw+"','"+cpw+"','"+phno+"')", con);
            cmd.ExecuteNonQuery();
            con.Close();
            
        }
       
    }
}

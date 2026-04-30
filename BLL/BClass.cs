using DAL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace BLL
{
    public class BClass
    {
        public void Insert(string name,int age,string email,string pw,string cpw,string phno)
        {
            DClass d=new DClass();
            d.Insert(name,age,email,pw,cpw,phno);
        }
    }
}

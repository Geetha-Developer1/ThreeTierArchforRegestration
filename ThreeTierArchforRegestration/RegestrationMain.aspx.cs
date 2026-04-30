using BLL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.DynamicData;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ThreeTierArchforRegestration
{
    public partial class RegestrationMain : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection("Data Source=DESKTOP-UA0O1ET\\SQLEXPRESS;Initial Catalog=ADODotNetDB;Integrated Security=true;");
        BClass b = new BClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            //UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            if (!IsPostBack)
                griddata();
        }
        public void griddata()
        {
            
            SqlCommand cmd = new SqlCommand("select * from regestration", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);
            gvdata.DataSource = ds;
            gvdata.DataBind();

        }
        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            string name = txtname.Text;
            int age=Convert.ToInt32(txtage.Text);
            string email=txtemail.Text;
            string pw=txtpw.Text;
            string cpw=txtcpw.Text;
            string phno=txtphno.Text;

            b.Insert(name, age, email, pw, cpw, phno);
            griddata();
        }

        protected void gvdata_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvdata.PageIndex = e.NewPageIndex;
            griddata();
        }

        protected void gvdata_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvdata.EditIndex = -1;
            griddata();
        }

        protected void gvdata_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            con.Open();
            GridViewRow gvr = gvdata.Rows[e.RowIndex];
            int rid = Convert.ToInt32(gvdata.DataKeys[e.RowIndex].Value);
            SqlCommand cmd = new SqlCommand("Delete from regestration where rid=@rid", con);
            cmd.Parameters.AddWithValue("@rid", rid);
            cmd.ExecuteNonQuery();
            con.Close();
            griddata();
        }

        protected void gvdata_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            con.Open();
            GridViewRow gvr = gvdata.Rows[e.RowIndex];
            int rid = Convert.ToInt32(gvdata.DataKeys[e.RowIndex].Value);
            string rname = ((TextBox)gvr.FindControl("txtgvname")).Text;
            int age = Convert.ToInt32(((TextBox)gvr.FindControl("txtgvage")).Text);
            string email = ((TextBox)gvr.FindControl("txtgvemail")).Text;
            string mobileno = ((TextBox)gvr.FindControl("txtgvphno")).Text;

            SqlCommand cmd=new SqlCommand("Update regestration set rname=@rname,age=@age,email=@email,mobileno=@mobileno where rid=@rid",con);
            cmd.Parameters.AddWithValue("@rid", rid);
            cmd.Parameters.AddWithValue("@rname", rname);
            cmd.Parameters.AddWithValue("@age", age);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@mobileno", mobileno);

            cmd.ExecuteNonQuery();
            con.Close();
            griddata();
        }

        protected void gvdata_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvdata.EditIndex = e.NewEditIndex;
            griddata();
        }
    }
}
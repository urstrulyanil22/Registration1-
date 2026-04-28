using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Registration1
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        SqlConnection conn = new SqlConnection("Data Source=.;Initial Catalog=userdatabase222; Integrated Security=True");
        SqlCommand cmd;
        SqlDataAdapter da;

        string habbies = "";
        void Bindgridviw()
        {
            cmd = new SqlCommand("SELECT * FROM regi2", conn);

            da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();

            da.Fill(dt);

            grid1.DataSource = dt;
            grid1.DataBind();


        }
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                Bindgridviw();
            }
        }
             protected void btninsert_Click(object sender, EventArgs e)
             { 
            foreach (ListItem item in chkhabbies.Items)
             {
                if (item.Selected)
                {
                    habbies += item.Text + ",";
                }
             }
            conn.Open();

            SqlCommand cmd = new SqlCommand(
            "INSERT INTO regi2 VALUES ('"
            + txtfname.Text + "','" +
            txtname.Text + "','"
            + txtemail.Text + "','"
            + txtphn.Text + "','"
            + txtadd.Text + "','"
              + radiogen.SelectedValue + "','"
            + txtdob.Text + "','"
            + ddlcourse.SelectedValue + "','"
            + txtpass.Text + "','"
            + txtcpass.Text + "','" + habbies + "')", conn);

            cmd.ExecuteNonQuery();

            conn.Close();

            Bindgridviw();
            //clear();

        }
        protected void grid1_pageindexchanging(object sender, GridViewPageEventArgs e)
        {
            grid1.PageIndex = e.NewPageIndex;
            Bindgridviw();
        }
        protected void grid1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            grid1.EditIndex = e.NewEditIndex;
            Bindgridviw();
        }
        protected void grid1_RowCancelEdit(object sender, GridViewCancelEditEventArgs e)
        {
            grid1.EditIndex = -1;
            Bindgridviw();
        }
        protected void grid1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            conn.Open();
            GridViewRow grd = grid1.Rows[e.RowIndex];
            int pid = Convert.ToInt32(grid1.DataKeys[e.RowIndex].Value);
            string fistname = ((TextBox)grd.FindControl("txtfistname")).Text;
            string lastname = ((TextBox)grd.FindControl("txtlastname")).Text;
            string email = ((TextBox)grd.FindControl("txtemail")).Text;
            string phn = ((TextBox)grd.FindControl("txtphone")).Text;
            string gender = ((TextBox)grd.FindControl("txtgender")).Text;
            //string gender = ((RadioButtonList)grd.FindControl("txtgender")).SelectedValue;
            string dob = ((TextBox)grd.FindControl("txtdob")).Text;
            string course = ((TextBox)grd.FindControl("txtcourse")).Text;
            //string course = ((DropDownList)grd.FindControl("")).Text;
            string password = ((TextBox)grd.FindControl("txtpassword")).Text;
            string cpassword = ((TextBox)grd.FindControl("txtcpassword")).Text;
            string habbies = ((TextBox)grd.FindControl("txthabbies")).Text;
            cmd = new SqlCommand("update regi2 set fistname=@fistname," + "lastname=@lastname," + "email=@email," + "phn=@phn," + "gender=@gender," + "course=@course," + "password=@password," + "cpassword=@cpassword," + "habbies=@habbies where pid=@id", conn);
            cmd.Parameters.AddWithValue("@fistname", fistname);
            cmd.Parameters.AddWithValue("@lastname", lastname);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@phn", phn);
            cmd.Parameters.AddWithValue("@gender", gender);
            cmd.Parameters.AddWithValue("@course", course);
            cmd.Parameters.AddWithValue("@password", password);
            cmd.Parameters.AddWithValue("@cpassword", cpassword);
            cmd.Parameters.AddWithValue("@habbies", habbies);
            cmd.Parameters.AddWithValue("@id", pid);
            cmd.ExecuteNonQuery();
            conn.Close();
            grid1.EditIndex = -1;
            Bindgridviw();
        }
        protected void grid1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            conn.Open();
            int pid = Convert.ToInt32(grid1.DataKeys[e.RowIndex].Value);
            cmd = new SqlCommand("delete from regi2 where pid=@id", conn);
            cmd.Parameters.AddWithValue("@id", pid);
            cmd.ExecuteNonQuery();
            conn.Close();
            Bindgridviw();



        }


    }
    
}
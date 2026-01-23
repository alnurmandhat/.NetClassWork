using System;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using mvc_Demo.Models;

namespace mvc_Demo.DB_Connection
{
    public class studentDB
    {
        public void AddStudent(student s) //model name pass with create object 
        {
            SqlConnection con = new SqlConnection("Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=E:\\.net-section1\\mvc_Demo\\mvc_Demo\\App_Data\\studentDB.mdf;Integrated Security=True");

            SqlCommand cmd = new SqlCommand("INSERT INTO Student Values(@sname, @sage , @scity)" ,con);
            cmd.Parameters.AddWithValue("@sname", s.name);
            cmd.Parameters.AddWithValue("@sage", s.age);
            cmd.Parameters.AddWithValue("@scity", s.city);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

        }


        //get student id and fetch that student data
        public student GetStudentById(int id)
        {
            student s = null;

            using (SqlConnection con = new SqlConnection(
                "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=E:\\.net-section1\\mvc_Demo\\mvc_Demo\\App_Data\\studentDB.mdf;Integrated Security=True"))
            {
                string query = "SELECT * FROM Student WHERE student_id = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", id);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    s = new student();
                    s.student_id = Convert.ToInt32(dr["student_id"]);
                    s.name = dr["name"].ToString();
                    s.age = Convert.ToInt32(dr["age"]);
                    s.city = dr["city"].ToString();
                }

                con.Close();
            }

            return s;
        }

        public void UpdateStudent(student s)
        {
            SqlConnection con = new SqlConnection(
                "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=E:\\.net-section1\\mvc_Demo\\mvc_Demo\\App_Data\\studentDB.mdf;Integrated Security=True");
            SqlCommand cmd = new SqlCommand(
                "UPDATE Student SET name=@name, age=@age, city=@city WHERE student_id=@student_id",
                con);
            cmd.Parameters.AddWithValue("@student_id", s.student_id);
            cmd.Parameters.AddWithValue("@name", s.name);
            cmd.Parameters.AddWithValue("@age", s.age);
            cmd.Parameters.AddWithValue("@city", s.city);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
        }
        //delete data
        public void DeleteStudent(int id)
        {
            using (SqlConnection con = new SqlConnection(
                "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=E:\\.net-section1\\mvc_Demo\\mvc_Demo\\App_Data\\studentDB.mdf;Integrated Security=True"))
            {
                string query = "DELETE FROM Student WHERE student_id=@id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", id);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
        }




        public List<student> GetStudents()
        {
            List<student> list = new List<student>();

            SqlConnection con = new SqlConnection(
                "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=E:\\.net-section1\\mvc_Demo\\mvc_Demo\\App_Data\\studentDB.mdf;Integrated Security=True");

            SqlCommand cmd = new SqlCommand("SELECT * FROM Student", con);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            while (dr.Read())
            {
                student s = new student();
                s.student_id = Convert.ToInt32(dr["student_id"]);
                s.name = dr["name"].ToString();
                s.age = Convert.ToInt32(dr["age"]);
                s.city = dr["city"].ToString();

                list.Add(s);
            }

            con.Close();
            return list;
        }


    }
}
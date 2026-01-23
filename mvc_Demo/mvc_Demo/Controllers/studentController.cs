using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using mvc_Demo.DB_Connection;
using mvc_Demo.Models;

namespace mvc_Demo.Controllers
{
    public class studentController : Controller
    {
        //create db object
        studentDB db = new studentDB();
        // GET: student
        [HttpGet]
        //add student form view call
        public ActionResult AddStudent()
        {
            return View();
        }

        [HttpPost]
        //add data
        public ActionResult AddStudent(student s1)
        {
            if(ModelState.IsValid)
            {
                db.AddStudent(s1);
                TempData["msg"] = "Student data inserted successfully!";
                return RedirectToAction("FetchStudent");
            }
            return View(s1);
        }
        [HttpGet]
        //edit student form fetch or view
        public ActionResult EditStudent(int id) {
            studentDB db = new studentDB();

            // Fetch single student by ID
            student s = db.GetStudentById(id);

            if (s == null)
            {
                return HttpNotFound();
            }

            return View(s);
        }
        [HttpPost]
        //update data 
        public ActionResult EditStudent(student s1)
        {
            if (ModelState.IsValid) { 
                db.UpdateStudent(s1);
                TempData["msg"] = "Student data Updated Successfully";
                return RedirectToAction("FetchStudent");
            }
            return View();
        }

        //delete form fetch id
        public ActionResult DeleteStudent(int id)
        {
            studentDB db = new studentDB();
            db.DeleteStudent(id);
            TempData["msg"] = "Student data Deleted Successfully";

            return RedirectToAction("FetchStudent");
            
        }
        //fetch data from database in table formate
        public ActionResult FetchStudent(student s1)
        {
            var data = db.GetStudents();
            return View(data);
        }
    }
}
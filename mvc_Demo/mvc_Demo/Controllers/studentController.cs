using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace mvc_Demo.Controllers
{
    public class studentController : Controller
    {
        // GET: student
        public ActionResult AddStudent()
        {
            return View();
        }
    }
}
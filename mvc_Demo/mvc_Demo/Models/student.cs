using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;
//adio.net frame work

namespace mvc_Demo.Models
{
    public class student
    {
        //property only not table prop
        [Key]
        [Required]
        public int student_id{ get; set; }

        [Required(ErrorMessage ="Enter Name")]
        public string name{ get; set; }

        [Required(ErrorMessage ="Enter Age")]
        public int age{ get; set; }

        [Required(ErrorMessage ="Enter City")]
        public int city{ get; set; }

        
    }
}
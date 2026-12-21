const student = [
{
id: 1,
name: "Bonnie Smith",
email:"bonnie@example.com",
course: "JavaScript",
marks:69,
city:"New York",
isactive:true,
},
{
id:2,
name:"Rahul Patil",
email:"rahul@gmail.com",
course:"MERN Stack",
marks:85,
city:"Pune",
isActive:true, 
},
{
id:3,
name:"Priya Sharma",
email:"priya@gmail.com",
course:"MERN Stack",
marks:90,
city:"Mumbai",
isActive:true, 
},
{
id:4,
name:"Amit Deshmukh",
email:"amit@gmail.com",
course:"Python",
marks:60,
city:"Pune",
isActive:false, 
},
{
id:5,
name:"Sneha Joshi",
email:"sneha@gmail.com",
course:"Java",
marks:55,
city:"Mumbai",
isActive:true, 
},
{
id:6,
name:"Neha Pawar",
email:"neha@gmail.com",
course:"Python",
marks:80,
city:"Pune",
isActive:true, 
},
]

//1st
console.log("Question 1");
 student.forEach((e)=>{
 console.log(e);
 })

//2nd
console.log("Question 2");
student.map((e)=>{
console.log(e.name);
console.log(e.email);
console.log(e.course);
})

//3rd
console.log("Question 3");
student.filter((e)=>{
    if(e.course==="MERN Stack"){
        console.log(e);
    }})

//4th
console.log("Question 4");
    student.filter((e)=>{
    if(e.marks>=75){
        console.log(e);
    }})

//5th
console.log("Question 5");
    const result=student.find((e)=> e.id===3);
    console.log(result);

//6th
//console.log("Question 6");
//student.sort((a,b)=>a.marks-b.marks).forEach((e)=>{

//7th
console.log("Question 7");
student.map((e)=>{
    console.log(e.name.toUpperCase());
});


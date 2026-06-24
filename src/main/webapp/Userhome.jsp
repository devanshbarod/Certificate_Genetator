<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TechOcean Technology</title>
     <link
          rel="stylesheet"
          type="text/css"
          href="userhome.css"
        />
</head>
<body>
    <!-- NAVBAR -->
    <header id="navbar">
        <div class="navbar">
            <div class="logo">
                <img src="image\images-removebg-preview.png" alt="Classroom" class="logo">
            </div>

            <nav>
                <ul>
                    <li><a href="#navbar" class="active">HOME</a></li>
                    <li><a href="#why-choose-us">ABOUT US</a></li>
                    <li><a href="#courses-section">COURSES</a></li>
                    <li><a href="#intro-section">CONTACT</a></li>
                    <li><a href="usercertificate?username=${username}">CERTIFICATE</a></li>
                    <li><a href="#">${username}</a></li>
                    <li><a href="#">LOGOUT</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <!-- HERO -->
    <section class="hero">
        <div class="hero-content">
            <p>TECH OCEAN TECHNOLOGY</p>
            <h1><span>PROGRAMMER'S</span><br>CLASSROOM</h1>
            <a href="#" class="btn">DISCOVER MORE</a>
        </div>
    </section>

    <section class="why-choose-us" id="why-choose-us">
        <div class="container">
            <div class="section-title">
                <h2>Why choose Tech Ocean Technology?</h2>
            </div>

            <div class="content-wrapper">
                <div class="image-stack">
                    <img src="image/images-removebg-preview.png" alt="Classroom" class="main-img">
                    <img src="image/images-removebg-preview.png" alt="Nature" class="back-img">
                </div>
                <div class="text-content">
                    <h2>Best Education</h2>
                    <p>Choosing the right educational path is a pivotal decision, and at TechOceanTechnology, we're dedicated to empowering you with the information you need to make informed choices. We believe that the "best" education is subjective and depends on individual aspirations, learning styles, and career goals.</p>
                </div>
            </div>
        </div>
    </section>
    <section class="courses-section" id="courses-section">
        <div class="section-header">

            <center>
            <h2>
                Explore Our Courses <br>
                <span></span>
            </h2></center>
            <p>
                We offer robust placement support, helping students secure jobs in top IT
                companies. Our high placement rates speak for themselves.
            </p>
        </div>

        <div class="courses">
            <div class="course-card">
                <div class="icon">📊</div>
                <h3>JAVA</h3>
                <a href="#">LEARN MORE →</a>
            </div>

            <div class="course-card">
                <div class="icon">🐍</div>
                <h3>Python</h3>
                <a href="#">LEARN MORE →</a>
            </div>

            <div class="course-card">
                <div class="icon">💻</div>
                <h3>Full Stack Development</h3>
                <a href="#">LEARN MORE →</a>
            </div>

            <div class="course-card">
                <div class="icon">🤖</div>
                <h3>C/C++</h3>
                <a href="#">LEARN MORE →</a>
            </div>
        </div>

    </section>

    <section class="intro-section" id="intro-section">
        <div class="container flex-row">
            <div class="intro-text">
                <p>At <span class="highlight-orange">TechOcean Technology</span>, we empower individuals with the digital skills they need to succeed in the 21st century. Our comprehensive programs cover a wide range of in-demand technologies, from foundational computer literacy to advanced programming and web development. We offer flexible learning options, expert instructors, and a supportive learning environment to help you achieve your career goals. We are a leading provider of computer education and training, dedicated to equipping individuals with the essential digital skills needed to thrive in today's rapidly evolving technological landscape.</p>
            </div>

            <div class="enquiry-card">
                <div class="enquiry-header">
                    For Quick Enquiry, Leave your <span class="highlight-orange">E-Mail and Phone number</span>
                </div>
                <form class="enquiry-form" action="inquire" method="post">
                    <input type="text" name="name" placeholder="Your Name">
                    <input type="email" name="email" placeholder="Your Email">
                    <input type="tel" name="phone" placeholder="Your Phone Number">

                      <select  name="course">
                        <option value="" disabled selected>Choose an Course</option>
                        <option value="java">JAVA</option>
                        <option value="python">PYTHON</option>
                        <option value="c/c++">C/C++</option>
                      </select><br><br>

                    <button type="submit">SUBMIT</button>
                </form>
            </div>
        </div>
    </section>

    <section class="contact-us">
            <div class="container flex-row">
                <div class="contact-details">
                    <h2>Contact Us</h2>
                    <hr>
                    <h3>TechOcean Technology</h3>
                    <p><span class="accent">Add</span> G-1 Nakoda Apartment, Sillicon City, Indore, MP-452012</p>
                    <p><span class="accent">Mobile</span> 8839955456</p>
                    <p><span class="accent">WhatsApp</span> 8602164465</p>
                    <p><span class="accent">E-mail</span> 9026155155</p>
                    <p><span class="accent">Website</span> techoceantechnology.in</p>
                    <p><span class="accent">Instagram</span> @tceeducation</p>
                </div>
                <div class="map-container">
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d117763.55530364177!2d-43.4357!3d-23.00!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zMjPCsDAwJzAwLjAiUyA0M8KwMjYnMDguNCJX!5e0!3m2!1sen!2sbr!4v1600000000000!5m2!1sen!2sbr" width="100%" height="350" style="border:0;" allowfullscreen="" loading="lazy"></iframe>
                </div>
            </div>
        </section>
</body>
</html>

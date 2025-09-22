<%@ Page Title="" Language="C#" MasterPageFile="~/BusBookingMaster.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="BusBookingProject.Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

   
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins&display=swap');

:root {

    /**
     * COLORS
     */
  
    --gold-crayola: hsl(38, 61%, 73%);
    --quick-silver: hsla(0, 0%, 65%, 1);
    --davys-grey: hsla(30, 3%, 34%, 1);
    --smoky-black-1: hsla(40, 12%, 5%, 1);
    --smoky-black-2: hsla(30, 8%, 5%, 1);
    --smoky-black-3: hsla(0, 3%, 7%, 1);
    --eerie-black-1: hsla(210, 4%, 9%, 1);
    --eerie-black-2: hsla(210, 4%, 11%, 1);
    --eerie-black-3: hsla(180, 2%, 8%, 1);
    --eerie-black-4: hsla(0, 0%, 13%, 1);
    --white: hsla(0, 0%, 100%, 1);
    --white-alpha-20: hsla(0, 0%, 100%, 0.2);
    --white-alpha-10: hsla(0, 0%, 100%, 0.1);
    --black: hsla(0, 0%, 0%, 1);
    --black-alpha-80: hsla(0, 0%, 0%, 0.8);
    --black-alpha-15: hsla(0, 0%, 0%, 0.15);
}  

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
    transition: .2s linear;
    outline: none; border: none;
    text-transform: capitalize;
}

html{

    scroll-behavior: smooth;
    scroll-padding-top: 6rem;
    overflow-x: hidden;

}

body {
    display: block;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background: url(../Assets/andy-kuo-xho5McIRNWY-unsplash.jpg) no-repeat;
    background-size: cover;
    background-position: center;
    transition: 0.5s ease-in-out; 
}

header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 50px;
    background-image: url(Assets/icons8-bus-100.png);
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 20px;
    z-index: 99;
    box-shadow: 0.5rem 1rem rgba(0, 0, 0, 0.5);
}

.Logo {
    color: rgb(44, 44, 44);
    font-size: 1.5em;
}

.nav {
    flex: 1;
    display: flex;
    justify-content: center;
}

.nav ol {
    display: flex;
    list-style: none;
    justify-content: center;
    align-items: center;
    padding: 0;
}

.login-link {
    text-decoration: none;
    display: flex;
    align-items: center;
    font-family: 'Poppins', sans-serif;
    transition: color 0.5s ease-in-out;
}

.login-link ion-icon {
    font-size: 2em;
    margin-right: 10px;
    vertical-align: middle;
}

.login-link:hover {
    color: #ed174c;
}

.heading{
    text-align: center;
    font-size: 4rem;
    color: #333;
    padding: 1rem;
    margin: 2rem 0;
    background: rgba(255, 51, 153, .05);

}

.heading span{
   color: white; 
}

.menu2{
    position: absolute;
    right: 5%;
    font-size: 2.8rem;
    color: #8338ec;
    cursor: pointer;
    display: none;
    z-index: 800;
}



.btn {
    position: relative;
    width: 25px;
    height: 25px;
    -webkit-appearance: none;
    appearance: none;
    cursor: pointer;
    display: none;
}

.btn::before {
    content: '\f0c9';
    position: absolute;
    top: 0;
    left: 0;
    font-family: 'Font Awesome 5 Free';
    font-weight: 700;
    font-size: 2em;
    display: none;
}

.nav ol li {
    margin: 1em;
}

.nav ol li a {
    text-decoration: none;
    padding: 0.2em 1.2em 0.9em 1.2em;
    border-radius: 10px 10px 0 0;
    color: rgb(39, 39, 39);
    transition: all 0.4s;
    position: relative;
    z-index: 1;
}

.nav ol li a::before {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    width: 100%;
    height: 41px;
    border-radius: 10px 10px 0 0;
    background: #853333;
    transform-origin: bottom;
    background: linear-gradient(to right, #2C5364, #203A43, #0F2027);
    transform: scaleY(0.05);
    z-index: -1;
    transition: all 0.4s;
}

.nav ol li a:hover::before {
    transform: scaleY(1.1);
}

.nav ol li a:hover {
    color: white;
}

.nav ol li a.active {
    color: white;
    background-color: #ed174c;
    border-radius: 10px 10px 0 0;
}

section {
    padding: 2rem 9%;
    transition: padding 0.5s ease-in-out; 
}

.btnrsrv {
    display: inline-block;
    margin-top: 1rem;
    border-radius: 5rem;
    background: #ed174c;
    color: #fff;
    padding: 0.9rem 3.5rem;
    cursor: pointer;
    font-size: 1.7rem;
    transition: 0.5s ease-in-out; 
}

.btnrsrv:hover {
    background: #333;
}


.home {
    text-align: center;
    padding: 80px 20px;
    background-color: #f5f5f5; 
    color: #333; 
    background: url(Assets/dele-oke-Kg_B2LMPTLs-unsplash.jpg) no-repeat;
    background-size: cover;
    background-position: center;
}

.restaurant-title {
    margin-top: 50PX;
    font-size: 5rem;
    margin-bottom: 50px;
    animation: floatTitle 4s infinite ease-in-out; 
}

.restaurant-title span {
    color: #e44d26; 
    font-size: 5rem;
}

.tagline {
    font-size: 1.5rem;
    margin-bottom: 20px;
    color: var(--gold-crayola); 
}

.intro p {
    font-size: 2rem;
    line-height: 1.6;
    margin-bottom: 30px;
    color: #fff;
}

.features {
    display: flex;
    justify-content: space-around;
    align-items: stretch;
    flex-wrap: wrap;
}

.feature {
    flex: 1;
    margin: 10px;
    padding: 20px;
    background-color: var(--gold-crayola); 
    border-radius: 10px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s ease-in-out;
}

.feature:hover {
    transform: scale(1.05);
}

.feature img {
    width: 60px;
    height: 60px;
    margin-bottom: 10px;
}

.feature h3 {
    font-size: 1.5rem;
    margin-bottom: 10px;
}

.feature p {
    font-size: 1rem;
    line-height: 1.4;
}

.btn-reserve {
    display: inline-block;
    padding: 12px 24px;
    background-color: #e44d26; 
    color: #fff; 
    text-decoration: none;
    border-radius: 5px;
    transition: background-color 0.3s;
}

.btn-reserve:hover {
    background-color: #333; 
}

@keyframes floatTitle {
    0%, 100% {
        transform: translateY(0);
    }
    50% {
        transform: translateY(-10px);
    }
}


.about {
    text-align: center;
    padding: 80px 20px;
    background-color: #1e1e1e; 
    color: #fff; 
}

.heading {
    color: #ffd700; 
    margin-bottom: 30px;
}

.row {
    display: flex;
    justify-content: center;
    align-items: center;
}

.video-container {
    position: relative;
    overflow: hidden;
    border-radius: 15px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

video {
    width: 50%;
}

.overlay {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.5); 
    z-index: 1;
}

.video-container h2,
.video-container .content {
    position: relative;
    z-index: 2;
}

.video-container h2 {
    font-size: 2.5rem;
    margin-bottom: 20px;
}

.content {
    padding: 20px;
}

.content h3 {
    font-size: 1.8rem;
    margin-bottom: 10px;
}

.content p {
    font-size: 1.2rem;
    line-height: 1.6;
    margin-bottom: 20px;
}

.btn-learn-more {
    display: inline-block;
    padding: 10px 20px;
    background-color: #ffd700; 
    color: #1e1e1e; 
    text-decoration: none;
    border-radius: 5px;
    transition: background-color 0.3s;
}

.btn-learn-more:hover {
    background-color: #333; 
}



@media (max-width: 900px) {
    .btn {
        display: flex;
        z-index: 100;
    }

    .nav {
        width: 100%;
        height: 400px;
        position: absolute;
        top: 50px;
        left: 0;
        display: flex;
        justify-content: center;
        background:url(Assets/Wave.svg);
        transform: translateY(-110%);
        transition: all 0.4s;
        flex-direction: column;
    }

    input:checked ~ .nav {
        transform: translateY(0%);
    }

    input:checked::before {
        content: '\f00d';
    }

    section {
        padding: 2rem;
    }

    .home {
        background-position: left;
    }

    .menu2 {
        display: inline-flex;
        padding-right: 75px;
        }
    
        #check:checked~.menu2 #menu-icon{
            display: none;
        }
    
        .menu2 #close-icon{
            display:none;
        }
    
        #check:checked~.menu2 #close-icon{
            display: block;
        }
    .nav ol {
        flex-direction: column;
        text-align: center;
    }

    .home .content h3 {
        font-size: 3rem;
    }

    .home .content span {
        font-size: 2.5rem;
    }

    .about .row {
        flex-direction: column;
    }

    .heading {
        font-size: 3rem;
    }


}



@keyframes fadeIn {
    from {
        opacity: 0;
    }
    to {
        opacity: 1;
    }
}

@keyframes floatAnimation {
    from {
      transform: translateY(0);
    }
    to {
      transform: translateY(-20px);
    }
  }


.promotions {
    display: flex;
    justify-content: space-around;
    align-items: center;
    flex-wrap: wrap;
    padding: 2rem;
    background-color: #a8dadc; 
    border-radius: 15px;
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

.promotion-item {
    width: 350px;
    height: 500px; 
    margin: 1rem;
    text-align: center;
    background-color: var(--gold-crayola); 
    border-radius: 15px;
    overflow: hidden;
    position: relative;
    transition: transform 0.3s ease-in-out;
}

.promotion-item:nth-child(odd) {
    transform: rotate(-5deg);
}

.promotion-item:nth-child(even) {
    transform: rotate(5deg);
}

.promotion-item:hover {
    transform: scale(1.05) rotate(0);
}

.promotion-item img {
    width: 100%;
    height: 70%; 
    object-fit: cover;
    border-top-left-radius: 15px;
    border-top-right-radius: 15px;
}

.promotion-content {
    position: absolute;
    bottom: 0;
    left: 0;
    width: 100%;
    padding: 1.5rem;
    box-sizing: border-box;
    background: linear-gradient(to bottom, transparent, #fff); 
    color: #333; 
    border-bottom-left-radius: 15px;
    border-bottom-right-radius: 15px;
    transform: translateY(100%);
    transition: transform 0.3s ease-in-out;
}

.promotion-item:hover .promotion-content {
    transform: translateY(0);
}

.promotion-content h2 {
    font-size: 1.5rem;
    margin-bottom: 0.5rem;
}

.promotion-content p {
    font-size: 1rem;
    margin-bottom: 0.5rem;
}


.promotion-item .promotion-content {
    opacity: 0;
    transition: opacity 0.5s ease-in-out;
}

.promotion-item:hover .promotion-content {
    opacity: 1;
}


.services {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-around;
    align-items: center;
    padding: 2rem;
    background: url(Assets/kirklai-y2b2nPmy_LY-unsplash.jpg) no-repeat;
    background-size: cover;
    background-position: center;
    color: #fff; 
}

.service {
    width: 100%; 
    max-width: 400px; 
    margin: 1.5rem;
    text-align: left;
    background: rgba(255, 255, 255, 0.9);
    border-radius: 10px;
    overflow: hidden;
    position: relative;
    transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
}

.service:hover {
    transform: scale(1.05);
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
}

.service img {
    width: 100%;
    height: 300px;
    object-fit: cover;
    border-top-left-radius: 10px;
    border-top-right-radius: 10px;
    transition: transform 0.3s ease-in-out;
}

.service:hover img {
    transform: scale(1.1);
}

.service-content {
    padding: 1.5rem;
}

.service-content h3 {
    font-size: 1.8rem;
    margin-bottom: 0.5rem;
    color: #333;
    transition: color 0.3s ease-in-out;
}

.service-content p {
    text-align: center;
    font-size: 1.2rem;
    color: #555;
    margin-top: 0.5rem;
    transition: color 0.3s ease-in-out;
}



.restaurant-details {
    text-align: center;
    padding: 80px 20px;
    background-color: #ffb703; 
}

.heading {
    color: #333; 
    margin-bottom: 30px;
}

.details-container {
    display: flex;
    justify-content: space-around;
    align-items: stretch;
    flex-wrap: wrap;
}

.details {
    flex: 1;
    position: relative;
    overflow: hidden;
    border-radius: 15px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s, box-shadow 0.3s;
    margin: 0 10px 20px;
    box-sizing: border-box; 
}

.details:hover {
    transform: scale(1.05);
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
}

.details img {
    width: 100%;
    height: 300px; 
    object-fit: cover;
    border-radius: 15px 15px 0 0;
    transition: transform 0.3s ease-in-out;
}

.details:hover img {
    transform: scale(1.2);
}

.details h2,
.details p {
    padding: 20px;
    margin: 0;
    font-size: 18px; 
    color: #333; 
}

/* Media Queries */
@media (max-width: 768px) {
    .details {
        flex: 1 1 100%; 
    }
}



#cover-section {
    position: relative;
    height: 100vh;
    background-image: url('Assets/dele-oke-YsbEtMuel1E-unsplash.jpg'); 
    background-size: cover;
    background-position: center;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #fff;
    text-align: center;
    overflow: hidden;
}


#cover-section h1 {
    font-size: 5em;
    margin-bottom: 150px;
    color: #ffc300;
    text-shadow: 2px 2px #ff0000;
    animation: floatAnimation 2s infinite alternate;
}

#cover-section p {
    font-size: 2em;
    margin-bottom: 30px;
}


@keyframes floatAnimation {
    from {
        transform: translateY(0);
    }
    to {
        transform: translateY(-10px);
    }
}

.footer{
    background:#000;
    padding:30px 0px;
    font-family: 'Play', sans-serif;
    text-align:center;
    }
    
    .footer .row{
    width:100%;
    margin:1% 0%;
    padding:0.6% 0%;
    color:gray;
    font-size:0.8em;
    gap: 20px;
    }
    
    .footer .row a{
    text-decoration:none;
    color:gray;
    transition:0.5s;
    }
    
    .footer .row a:hover{
    color:#fff;
    }
    
    .footer .row ul{
    width:100%;
    }
    
    .footer .row ul li{
    display:inline-block;
    margin:0px 30px;
    }
    
    .footer .row a i{
    font-size:2em;
    margin:0% 1%;
    }
    
    @media (max-width:720px){
    .footer{
    text-align:left;
    padding:5%;
    }
    .footer .row ul li{
    display:block;
    margin:10px 0px;
    text-align:left;
    }
    .footer .row a i{
    margin:0% 3%;
    }
    }

</style>

    <section id="cover-section">
        <div>
            <h1>SLTB <br> Bus Ticket Booking</h1>
            <p>Travel Safe Around The Country</p>
        </div>
    </section>

    <section class="home" id="home">
        <div class="content">
            <h1 class="restaurant-title">Welcome to <span>SLTB</span></h1>
            <p class="tagline">The Sri Lankan Transport Board</p>
            <div class="intro">
                <p>The Sri Lankan Transport Board (SLTB) is a state-owned public corporation responsible for providing public transportation services across Sri Lanka. It was established in 1958 under the Road Passenger Transport Act No. 64 of 1958.</p>
            </div>
            <div class="features">
                <div class="feature">
                    <img src="Assets/icons8-bus-94.png" alt="Chef Icon">
                    <h3>Services Offered</h3>
                    <p>SLTB operates a wide range of transportation services including bus services for urban, suburban, and rural areas. It plays a vital role in connecting remote areas to major cities and towns, ensuring accessibility to transportation for all citizens.</p>
                </div>
                <div class="feature">
                    <img src="Assets/icons8-bus-stop-48.png" alt="Menu Icon">
                    <h3>Fleet</h3>
                    <p> The SLTB manages a large fleet of buses, including both standard and luxury coaches, to cater to the diverse needs of passengers. The fleet includes both locally manufactured buses as well as imports from international manufacturers.</p>
                </div>
                <div class="feature">
                    <img src="Assets/icons8-bus-94 (1).png" alt="Ambiance Icon">
                    <h3>Coverage</h3>
                    <p>SLTB's services cover the entire island, reaching even the most remote areas of Sri Lanka. This extensive network helps facilitate the mobility of people for work, education, healthcare, and leisure activities.</p>
                </div>
            </div>
        </div>
    </section>


    <section class="restaurant-details" id="restaurant-details">
        <h1 class="heading"><span>Discover Our</span> Restaurant</h1>
        <div class="details-container">
            <div class="details">
                <img src="Assets/timur-m-OPWPCmqqsZM-unsplash.jpg" alt="Facilities Image">
                <h2>Predecessors and Establishment (Early 20th Century to 1958)</h2>
                <p>In 1958, the Sri Lankan government passed the Road Passenger Transport Act No. 64, which led to the establishment of the SLTB as a state-owned corporation. This marked the beginning of centralized public transportation management in Sri Lanka.</p>
            </div>
            <div class="details">
                <img src="Assets/yy.jpg" alt="Seating Image">
                <h2>Expansion and Development (1958 to Late 20th Century)</h2>
                <p>The 1960s and 1970s saw significant growth in SLTB's fleet and route network, with an emphasis on providing transportation access to remote and rural areas.</p>
            </div>
            <div class="details">
                <img src="Assets/ff.jpg" alt="Parking Image">
                <h2>Modernization and Challenges (Late 20th Century to Present)</h2>
                <p>In the late 20th century and into the 21st century, SLTB focused on modernizing its fleet, improving service quality, and implementing technological advancements.</p>
            </div>
        </div>
    </section>


    <section class="promotions" id="promotions">
        <h1 class="heading"><span>news snippets about </span> the Sri Lankan Transport Board</h1>
        
        <div class="promotion-item">
            <img src="Assets/First-Bus-TOTO.jpg" alt="Promotion Image">
            <div class="promotion-content">
                <h2>Sri Lankan Transport Board Implements Contactless Payment System for Bus Fares</h2>
                <p>The SLTB is rolling out a contactless payment system for bus fares, allowing passengers to use cards or mobile wallets. This aims to cut cash transactions, minimize contact, and improve travel. It's part of SLTB's commitment to using technology for passenger safety and convenience.</p>
            </div>
        </div>
    
        <div class="promotion-item">
            <img src="Assets/download.jpg" alt="Promotion Image">
            <div class="promotion-content">
                <h2>Sri Lankan Transport Board Launches Pilot Project for Electric Bus Fleet</h2>
                <p>SLTB takes a green leap with a pilot project introducing electric buses in urban routes. The initiative showcases their dedication to sustainability, aiming to cut emissions and modernize transport. Success could mean a future where electric buses dominate SLTB's fleet, paving the way for a greener Sri Lanka.</p>
            </div>
        </div>
    
        <div class="promotion-item">
            <img src="Assets/2.jpg" alt="Promotion Image">
            <div class="promotion-content">
                <h2>Sri Lankan Transport Board Unveils New Mobile App for Real-Time Bus Tracking</h2>
                <p>SLTB launches a mobile app for real-time bus tracking and journey planning. Powered by GPS, it provides accurate arrival times and alerts for disruptions. The app aims to enhance the passenger experience and reflects SLTB's commitment to digital innovation.</p>
            </div>
        </div>
    
       
    </section>
<section class="services" id="services">
    <h1 class="heading"><span>Our</span> Services</h1>

    <div class="service">
        <img src="Assets/kk.jpg" alt="Dine-In Image">
        <div class="service-content">
            <h3>Standard Bus Fares</h3>
            <p>he current standard bus fare for short-distance routes within city limits is 15 Sri Lankan Rupees (LKR), while fares for longer routes vary based on distance, ranging from 20 LKR to 100 LKR. Students and senior citizens enjoy a discounted fare of 50% off the standard rate upon presenting valid identification</p>
        </div>
    </div>

    <div class="service">
        <img src="Assets/download (1).jpg" alt="Takeout Image">
        <div class="service-content">
            <h3>Luxury Coach Services</h3>
            <p>SLTB offers luxury coach services for intercity travel at competitive rates. The luxury coach fares start from 300 LKR for short-distance routes and increase depending on the distance traveled and the amenities provided on board, such as air conditioning and comfortable seating.</p>
        </div>
    </div>

    <div class="service">
        <img src="Assets/wewd.jpg" alt="Delivery Image">
        <div class="service-content">
            <h3>Special Discounts and Promotions</h3>
            <p>LTB periodically introduces special discounts and promotions to incentivize passengers. Currently, there is a promotional offer for weekend travel, where passengers can avail of a 20% discount on ticket prices for all SLTB services between Friday evening and Sunday night. Additionally, passengers who purchase tickets through the SLTB mobile app receive a 10% discount on their fare. These promotions aim to encourage more people to choose public transportation and experience the convenience of traveling with SLTB.</p>
        </div>
    </div>


</section>

    <section class="about" id="about">
        <h1 class="heading"><span>About</span> Us</h1>
        <div class="row">
            <div class="video-container">
                <video src="Assets/videoplayback.mp4" loop autoplay muted></video>
                <div class="overlay"></div>
                <h2>The Sri Lankan Transport Board (SLTB)</h2>
                <div class="content">
                    <h3>Why Us</h3>
                    <p>Welcome to SLTB! Since [year], we've connected Sri Lanka with safe and reliable transportation. Our extensive bus network covers urban, suburban, and rural areas, ensuring accessibility for all. Committed to excellence, we prioritize safety and comfort in our well-maintained fleet. Sustainability and innovation drive us forward as we embrace new technologies. Trust SLTB for your travel needs.</p>
                    <a href="#" class="btn-learn-more">Learn More</a>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

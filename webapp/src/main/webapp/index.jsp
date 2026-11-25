
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DevOps & AI Automation | FutureTech</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #071426;
            color: white;
            line-height: 1.6;
        }

        header {
            background: #0d2039;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .logo {
            font-size: 25px;
            font-weight: bold;
            color: #00e5ff;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin-left: 25px;
            font-weight: 500;
        }

        nav a:hover {
            color: #00e5ff;
        }

        .hero {
            min-height: 550px;
            padding: 100px 8%;
            text-align: center;
            background: linear-gradient(135deg, #09203f, #142e59, #401b65);
        }

        .hero h1 {
            font-size: 52px;
            margin-bottom: 20px;
        }

        .hero h1 span {
            color: #00e5ff;
        }

        .hero p {
            max-width: 750px;
            margin: 0 auto 30px;
            font-size: 19px;
            color: #d5e4f5;
        }

        .btn {
            display: inline-block;
            background: #00c9e8;
            color: #071426;
            padding: 14px 30px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }

        .btn:hover {
            background: #ffffff;
            transform: translateY(-4px);
        }

        section {
            padding: 75px 8%;
            text-align: center;
        }

        .section-title {
            font-size: 35px;
            color: #00e5ff;
            margin-bottom: 15px;
        }

        .section-description {
            color: #bdcce0;
            margin-bottom: 40px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 25px;
        }

        .card {
            background: #102640;
            padding: 30px 22px;
            border-radius: 15px;
            border: 1px solid #234567;
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-10px);
            border-color: #00e5ff;
            box-shadow: 0 10px 30px #00e5ff22;
        }

        .card .icon {
            font-size: 48px;
            margin-bottom: 15px;
        }

        .card h3 {
            color: #00e5ff;
            margin-bottom: 12px;
        }

        .card p {
            color: #c3d2e4;
        }

        .tools {
            background: #0b1c31;
        }

        .tool-list {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 15px;
        }

        .tool {
            padding: 15px 25px;
            background: #173655;
            border-radius: 10px;
            color: #00e5ff;
            font-weight: bold;
            border: 1px solid #285577;
        }

        .banner {
            background: linear-gradient(90deg, #006b83, #502c92);
            padding: 65px 8%;
            text-align: center;
        }

        .banner h2 {
            font-size: 36px;
            margin-bottom: 15px;
        }

        footer {
            background: #030c18;
            text-align: center;
            padding: 30px;
            color: #9eb4cc;
        }

        footer span {
            color: #00e5ff;
        }

        @media(max-width: 700px) {
            header {
                flex-direction: column;
                gap: 15px;
            }

            nav a {
                margin: 0 7px;
                font-size: 13px;
            }

            .hero h1 {
                font-size: 36px;
            }
        }
    </style>
</head>

<body>

<header>
    <div class="logo">⚡ FUTURETECH</div>

    <nav>
        <a href="#home">Home</a>
        <a href="#services">Services</a>
        <a href="#tools">Tools</a>
        <a href="#about">About</a>
    </nav>
</header>

<!-- HERO SECTION -->
<div class="hero" id="home">
    <h1>WELCOME TO THE FUTURE OF <span>DEVOPS & AI</span></h1>

    <p>
        Transforming businesses through Cloud Computing,
        DevOps Engineering, Artificial Intelligence,
        Intelligent Automation and Modern Software Delivery.
    </p>

    <a href="#services" class="btn">Explore Our Services 🚀</a>
</div>

<!-- SERVICES SECTION -->
<section id="services">

    <h2 class="section-title">Our Technology Services</h2>

    <p class="section-description">
        Building smarter infrastructure and intelligent digital solutions.
    </p>

    <div class="cards">

        <div class="card">
            <div class="icon">☁️</div>
            <h3>Cloud Computing</h3>
            <p>
                Deploy and manage scalable infrastructure
                using Amazon AWS, Microsoft Azure and Google Cloud.
            </p>
        </div>

        <div class="card">
            <div class="icon">🔄</div>
            <h3>DevOps Engineering</h3>
            <p>
                Automate software development, continuous
                integration, continuous delivery and deployment.
            </p>
        </div>

        <div class="card">
            <div class="icon">🤖</div>
            <h3>AI Automation</h3>
            <p>
                Build intelligent workflows, AI-powered assistants,
                automated processes and smart business solutions.
            </p>
        </div>

        <div class="card">
            <div class="icon">🐳</div>
            <h3>Containerization</h3>
            <p>
                Package, deploy and manage applications using
                Docker and Kubernetes technologies.
            </p>
        </div>

        <div class="card">
            <div class="icon">🛡️</div>
            <h3>Cloud Security</h3>
            <p>
                Protect cloud infrastructure through identity
                management, monitoring and security automation.
            </p>
        </div>

        <div class="card">
            <div class="icon">⚙️</div>
            <h3>Infrastructure as Code</h3>
            <p>
                Provision and manage infrastructure automatically
                using Terraform, Ansible and CloudFormation.
            </p>
        </div>

    </div>
</section>

<!-- TECHNOLOGY TOOLS -->
<section class="tools" id="tools">

    <h2 class="section-title">Technologies We Use</h2>

    <p class="section-description">
        Modern tools powering the next generation of technology.
    </p>

    <div class="tool-list">
        <div class="tool">AWS</div>
        <div class="tool">Microsoft Azure</div>
        <div class="tool">Docker</div>
        <div class="tool">Kubernetes</div>
        <div class="tool">Jenkins</div>
        <div class="tool">Terraform</div>
        <div class="tool">Ansible</div>
        <div class="tool">Python</div>
        <div class="tool">GitHub</div>
        <div class="tool">Linux</div>
        <div class="tool">Artificial Intelligence</div>
        <div class="tool">Machine Learning</div>
    </div>

</section>

<!-- ABOUT SECTION -->
<section id="about">

    <h2 class="section-title">Why Choose FutureTech?</h2>

    <p class="section-description">
        We believe the future belongs to businesses and engineers
        who embrace automation, innovation and intelligent technology.
    </p>

    <div class="cards">

        <div class="card">
            <div class="icon">🚀</div>
            <h3>Innovation</h3>
            <p>Creating modern solutions for tomorrow's challenges.</p>
        </div>

        <div class="card">
            <div class="icon">⚡</div>
            <h3>Automation</h3>
            <p>Reducing repetitive tasks and increasing productivity.</p>
        </div>

        <div class="card">
            <div class="icon">🌍</div>
            <h3>Global Solutions</h3>
            <p>Building scalable solutions for organizations worldwide.</p>
        </div>

    </div>

</section>

<!-- CALL TO ACTION -->
<div class="banner">
    <h2>BUILD. AUTOMATE. INNOVATE.</h2>
    <p>Empowering the next generation of DevOps and AI Engineers.</p>
    <br>
    <a href="mailto:info@futuretech.com" class="btn">
        Contact Our Team
    </a>
</div>

<footer>
    <p>
        © <%= java.time.Year.now() %> <span>FUTURETECH</span> |
        DevOps & AI Automation Solutions
    </p>
    <p>Designed for the Future of Technology ⚡</p>
</footer>

</body>
</html>


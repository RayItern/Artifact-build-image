
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>RemoteTech Careers | Cloud & DevOps Jobs</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    background: #f3f6ff;
    color: #202b45;
}

header {
    background: linear-gradient(120deg, #101b50, #4326a8, #087ec4);
    color: white;
    padding: 25px 7%;
}

nav {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.logo {
    font-size: 27px;
    font-weight: bold;
}

.logo span {
    color: #42f5c5;
}

nav a {
    color: white;
    text-decoration: none;
    margin-left: 20px;
    font-weight: 500;
}

.hero {
    text-align: center;
    padding: 75px 15px 85px;
}

.hero h1 {
    font-size: clamp(32px, 5vw, 52px);
    margin-bottom: 18px;
}

.hero h1 span {
    color: #4fffc5;
}

.hero p {
    font-size: 18px;
    max-width: 750px;
    margin: auto;
    line-height: 1.7;
    color: #e0eaff;
}

.search-box {
    margin: 30px auto 0;
    max-width: 650px;
    display: flex;
    background: white;
    border-radius: 40px;
    padding: 7px;
}

.search-box input {
    flex: 1;
    border: none;
    outline: none;
    padding: 14px 20px;
    font-size: 15px;
    min-width: 0;
}

.search-box button {
    background: #05bd91;
    color: white;
    border: none;
    padding: 14px 27px;
    border-radius: 30px;
    cursor: pointer;
    font-weight: bold;
}

.stats {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    padding: 35px 7%;
    background: white;
    text-align: center;
}

.stat h2 {
    color: #4326a8;
    font-size: 32px;
}

.stat p {
    color: #68748d;
    margin-top: 5px;
}

section.jobs {
    padding: 55px 7%;
}

.section-title {
    text-align: center;
    margin-bottom: 30px;
}

.section-title h2 {
    font-size: 32px;
    color: #17245a;
    margin-bottom: 10px;
}

.section-title p {
    color: #69748b;
}

.filters {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 10px;
    margin-bottom: 35px;
}

.filters button {
    border: none;
    padding: 11px 20px;
    background: white;
    color: #342b77;
    border-radius: 25px;
    cursor: pointer;
    font-weight: bold;
    box-shadow: 0 3px 12px #dce2f2;
}

.filters button.active,
.filters button:hover {
    background: #4326a8;
    color: white;
}

.job-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 22px;
}

.job-card {
    background: white;
    padding: 25px;
    border-radius: 16px;
    box-shadow: 0 5px 20px rgba(30,50,100,.07);
    border-top: 5px solid #6651d9;
    transition: .3s;
}

.job-card:hover {
    transform: translateY(-7px);
    box-shadow: 0 12px 25px rgba(30,50,100,.13);
}

.job-icon {
    font-size: 35px;
    margin-bottom: 15px;
}

.job-card h3 {
    font-size: 20px;
    margin-bottom: 10px;
    color: #17245a;
}

.job-card p {
    color: #66718a;
    font-size: 14px;
    line-height: 1.6;
    margin-bottom: 15px;
}

.tag {
    display: inline-block;
    background: #e8f5ff;
    color: #0878bd;
    padding: 6px 11px;
    border-radius: 20px;
    font-size: 12px;
    margin: 3px 3px 10px 0;
}

.salary {
    color: #079c76;
    font-weight: bold;
    margin: 10px 0 17px;
}

.apply {
    display: block;
    text-align: center;
    text-decoration: none;
    background: linear-gradient(90deg, #4326a8, #087ec4);
    color: white;
    padding: 12px;
    border-radius: 8px;
    font-weight: bold;
}

.apply:hover {
    background: #05a982;
}

.no-results {
    display: none;
    text-align: center;
    padding: 30px;
    color: #66718a;
}

.banner {
    margin: 30px 7% 60px;
    background: linear-gradient(120deg, #101b50, #5927ba, #087ec4);
    padding: 55px 20px;
    text-align: center;
    border-radius: 20px;
    color: white;
}

.banner h2 {
    font-size: 30px;
    margin-bottom: 15px;
}

.banner p {
    line-height: 1.7;
    margin-bottom: 22px;
}

.banner a {
    display: inline-block;
    background: #43efbf;
    color: #12244d;
    text-decoration: none;
    padding: 13px 25px;
    border-radius: 30px;
    font-weight: bold;
}

footer {
    background: #101735;
    color: white;
    text-align: center;
    padding: 30px 15px;
}

footer p {
    color: #bdc8df;
    margin-top: 10px;
}

@media(max-width:650px) {
    nav {
        justify-content: center;
    }
    nav a {
        margin: 5px;
    }
    .hero {
        padding: 50px 10px;
    }
    .stats {
        grid-template-columns: 1fr;
    }
}
</style>
</head>

<body>

<header>
<nav>
    <div class="logo">🚀 Remote<span>Tech</span></div>
    <div>
        <a href="#">Home</a>
        <a href="#jobs">Find Jobs</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
    </div>
</nav>

<div class="hero">
    <h1>Build Your Future in <span>Cloud & DevOps</span></h1>
    <p>
        Discover exciting remote career opportunities in Cloud Computing,
        DevOps Engineering, AWS, Azure, Cybersecurity, Artificial Intelligence
        and Software Development. Work from anywhere in the world!
    </p>

    <div class="search-box">
        <input type="text" id="searchInput"
        placeholder="Search jobs, skills or technologies...">
        <button onclick="filterJobs()">Search Jobs</button>
    </div>
</div>
</header>

<div class="stats">
    <div class="stat">
        <h2>500+</h2>
        <p>Career Opportunities</p>
    </div>
    <div class="stat">
        <h2>100%</h2>
        <p>Remote-Friendly Focus</p>
    </div>
    <div class="stat">
        <h2>Worldwide</h2>
        <p>Global Career Focus</p>
    </div>
</div>

<section class="jobs" id="jobs">

<div class="section-title">
    <h2>Explore Remote Career Opportunities</h2>
    <p>Find your next opportunity in the technology industry.</p>
</div>

<div class="filters">
    <button class="active" onclick="setCategory('all',this)">All Jobs</button>
    <button onclick="setCategory('cloud',this)">Cloud Computing</button>
    <button onclick="setCategory('devops',this)">DevOps</button>
    <button onclick="setCategory('security',this)">Cybersecurity</button>
    <button onclick="setCategory('ai',this)">AI & ML</button>
    <button onclick="setCategory('software',this)">Software</button>
</div>

<div class="job-grid" id="jobGrid">

<div class="job-card" data-category="cloud">
    <div class="job-icon">☁️</div>
    <h3>AWS Cloud Engineer</h3>
    <p>Design, deploy and maintain scalable cloud infrastructure using AWS services.</p>
    <span class="tag">AWS</span><span class="tag">EC2</span><span class="tag">S3</span>
    <div class="salary">$70k - $130k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20AWS%20Cloud%20Engineer" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="cloud">
    <div class="job-icon">🔷</div>
    <h3>Azure Cloud Architect</h3>
    <p>Build secure enterprise cloud solutions, Azure networks and infrastructure architectures.</p>
    <span class="tag">Azure</span><span class="tag">Networking</span><span class="tag">Terraform</span>
    <div class="salary">$90k - $150k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20Azure%20Cloud%20Architect" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="devops">
    <div class="job-icon">⚙️</div>
    <h3>DevOps Engineer</h3>
    <p>Automate software delivery pipelines, manage infrastructure and improve deployment processes.</p>
    <span class="tag">Jenkins</span><span class="tag">Docker</span><span class="tag">CI/CD</span>
    <div class="salary">$80k - $145k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20DevOps%20Engineer" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="devops">
    <div class="job-icon">☸️</div>
    <h3>Kubernetes Engineer</h3>
    <p>Manage container orchestration, clusters, microservices and cloud-native workloads.</p>
    <span class="tag">Kubernetes</span><span class="tag">Helm</span><span class="tag">Docker</span>
    <div class="salary">$90k - $150k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20Kubernetes%20Engineer" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="devops">
    <div class="job-icon">🏗️</div>
    <h3>Terraform Engineer</h3>
    <p>Build infrastructure as code and automate AWS and Azure environments.</p>
    <span class="tag">Terraform</span><span class="tag">IaC</span><span class="tag">AWS</span>
    <div class="salary">$75k - $135k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20Terraform%20Engineer" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="security">
    <div class="job-icon">🔐</div>
    <h3>Cloud Security Engineer</h3>
    <p>Protect cloud infrastructure, configure security policies and investigate threats.</p>
    <span class="tag">IAM</span><span class="tag">SIEM</span><span class="tag">Defender</span>
    <div class="salary">$85k - $145k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20Cloud%20Security%20Engineer" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="security">
    <div class="job-icon">🛡️</div>
    <h3>Cybersecurity Analyst</h3>
    <p>Monitor security incidents, analyze vulnerabilities and protect organizational systems.</p>
    <span class="tag">SOC</span><span class="tag">SIEM</span><span class="tag">Incident Response</span>
    <div class="salary">$60k - $110k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20Cybersecurity%20Analyst" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="ai">
    <div class="job-icon">🤖</div>
    <h3>AI / Machine Learning Engineer</h3>
    <p>Develop intelligent applications, machine learning models and AI-powered solutions.</p>
    <span class="tag">Python</span><span class="tag">Machine Learning</span><span class="tag">AI</span>
    <div class="salary">$95k - $170k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20Machine%20Learning%20Engineer" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="software">
    <div class="job-icon">💻</div>
    <h3>Software Developer</h3>
    <p>Design and build modern web applications, APIs and enterprise software solutions.</p>
    <span class="tag">Java</span><span class="tag">Python</span><span class="tag">JavaScript</span>
    <div class="salary">$70k - $130k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20Software%20Developer" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="devops">
    <div class="job-icon">🔄</div>
    <h3>CI/CD Pipeline Engineer</h3>
    <p>Develop automated build, testing and deployment workflows for modern applications.</p>
    <span class="tag">Jenkins</span><span class="tag">GitHub Actions</span><span class="tag">Maven</span>
    <div class="salary">$75k - $130k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20CI%20CD%20Engineer" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="cloud">
    <div class="job-icon">🐧</div>
    <h3>Linux Cloud Administrator</h3>
    <p>Manage Linux servers, troubleshoot infrastructure and maintain cloud workloads.</p>
    <span class="tag">Linux</span><span class="tag">Bash</span><span class="tag">AWS</span>
    <div class="salary">$60k - $105k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20Linux%20Administrator" target="_blank">Apply for Jobs →</a>
</div>

<div class="job-card" data-category="devops">
    <div class="job-icon">📊</div>
    <h3>Site Reliability Engineer</h3>
    <p>Improve application reliability, monitoring, scalability and production performance.</p>
    <span class="tag">Prometheus</span><span class="tag">Grafana</span><span class="tag">K8s</span>
    <div class="salary">$95k - $155k / year</div>
    <a class="apply" href="https://www.linkedin.com/jobs/search/?keywords=Remote%20Site%20Reliability%20Engineer" target="_blank">Apply for Jobs →</a>
</div>

</div>

<div class="no-results" id="noResults">
    <h3>No matching jobs found.</h3>
    <p>Try another job title or technology.</p>
</div>
</section>

<div class="banner" id="about">
    <h2>Your Skills Can Take You Anywhere! 🌍</h2>
    <p>
        Build your technical skills, develop real-world projects,
        create an outstanding portfolio and connect with global employers.
        Your next remote technology career starts here.
    </p>
    <a href="https://www.linkedin.com/jobs/search/?f_WT=2" target="_blank">
        Explore Remote Jobs
    </a>
</div>

<footer id="contact">
    <h2>🚀 RemoteTech Careers</h2>
    <p>Powered by Cloud, DevOps, Innovation and Technology.</p>
    <p>© 2026 RemoteTech Careers. All Rights Reserved.</p>
    <p>Connecting Global Talent with Remote Opportunities.</p>
</footer>

<script>
let selectedCategory = "all";

function filterJobs() {
    const search = document.getElementById("searchInput")
        .value.toLowerCase();

    const cards = document.querySelectorAll(".job-card");
    let visible = 0;

    cards.forEach(card => {
        const matchesSearch = card.innerText.toLowerCase().includes(search);
        const matchesCategory =
            selectedCategory === "all" ||
            card.dataset.category === selectedCategory;

        if (matchesSearch && matchesCategory) {
            card.style.display = "block";
            visible++;
        } else {
            card.style.display = "none";
        }
    });

    document.getElementById("noResults").style.display =
        visible === 0 ? "block" : "none";
}

function setCategory(category, button) {
    selectedCategory = category;

    document.querySelectorAll(".filters button").forEach(btn => {
        btn.classList.remove("active");
    });

    button.classList.add("active");
    filterJobs();
}

document.getElementById("searchInput").addEventListener(
    "input", filterJobs
);
</script>

</body>
</html>


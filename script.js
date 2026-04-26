// ============================================
// MINIMAL JAVASCRIPT FOR INTERACTIVE FEATURES
// ============================================

document.addEventListener('DOMContentLoaded', function() {
    // Smooth scroll for navigation links
    setupSmoothScroll();
    
    // Add active link styling
    setupActiveNavigation();
});

// ============================================
// SMOOTH SCROLL FUNCTIONALITY
// ============================================

function setupSmoothScroll() {
    const navLinks = document.querySelectorAll('.nav__link');
    
    navLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            const href = this.getAttribute('href');
            
            // Only handle internal links
            if (href.startsWith('#')) {
                e.preventDefault();
                const targetId = href.substring(1);
                const targetElement = document.getElementById(targetId);
                
                if (targetElement) {
                    targetElement.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            }
        });
    });
}

// ============================================
// ACTIVE NAVIGATION HIGHLIGHTING
// ============================================

function setupActiveNavigation() {
    const navLinks = document.querySelectorAll('.nav__link');
    const sections = document.querySelectorAll('section[id]');
    
    window.addEventListener('scroll', function() {
        let currentSectionId = '';
        
        sections.forEach(section => {
            const sectionTop = section.offsetTop;
            const sectionHeight = section.clientHeight;
            
            if (window.pageYOffset >= sectionTop - 100) {
                currentSectionId = section.getAttribute('id');
            }
        });
        
        navLinks.forEach(link => {
            link.classList.remove('active');
            if (link.getAttribute('href') === '#' + currentSectionId) {
                link.classList.add('active');
            }
        });
    });
}

// ============================================
// UTILITY: PREVENT MULTIPLE CLICKS
// ============================================

function throttle(func, limit) {
    let inThrottle;
    return function(...args) {
        if (!inThrottle) {
            func.apply(this, args);
            inThrottle = true;
            setTimeout(() => inThrottle = false, limit);
        }
    };
}

// ============================================
// ANALYTICS & TRACKING (Optional)
// ============================================

// Track button clicks (integrate with your analytics service)
document.addEventListener('click', function(e) {
    const target = e.target;
    
    // Track CTA button clicks
    if (target.classList.contains('btn--primary')) {
        // Send event to analytics
        if (typeof gtag !== 'undefined') {
            gtag('event', 'cta_click', {
                'button_text': target.textContent,
                'button_url': target.href
            });
        }
    }
});

// ============================================
// CONSOLE WELCOME MESSAGE
// ============================================

console.log('%cМой интернет - VPN Сервис', 'color: #6366f1; font-size: 24px; font-weight: bold;');
console.log('%cВерсия 1.0 | Production Ready', 'color: #818cf8; font-size: 12px;');

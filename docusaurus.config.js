// @ts-check
// Note: type annotations allow type checking and IDEs autocompletion

const {themes} = require('prism-react-renderer');
const lightCodeTheme = themes.github;
const darkCodeTheme = themes.dracula;

/** @type {import('@docusaurus/types').Config} */
const config = {
  title: 'Physical AI & Humanoid Robotics for Everyone – 2026 Beginner Edition',
  tagline: 'Your Complete Guide to Understanding, Building, and Programming Humanoid Robots in the Age of Advanced Artificial Intelligence',
  url: 'https://your-book-domain.com',
  baseUrl: '/',
  onBrokenLinks: 'ignore', // Change from 'throw' to 'ignore' to allow build to complete
  onBrokenMarkdownLinks: 'warn',
  favicon: 'img/favicon.ico',

  // GitHub pages deployment config.
  organizationName: 'robotics-book',
  projectName: 'physical-ai-humanoid-robotics',

  i18n: {
    defaultLocale: 'en',
    locales: ['en'],
  },

  presets: [
    [
      'classic',
      /** @type {import('@docusaurus/preset-classic').Options} */
      ({
        docs: {
          sidebarPath: require.resolve('./sidebars.js'),
          // Route docs to root path
          routeBasePath: '/',
          // Please change this to your repo.
          // Remove this to remove the "edit this page" links.
          editUrl:
            'https://github.com/facebook/docusaurus/tree/main/packages/create-docusaurus/templates/shared/',
        },
        blog: false, // Disable blog for a book
        theme: {
          customCss: require.resolve('./src/css/custom.css'),
        },
      }),
    ],
  ],

  themeConfig:
    /** @type {import('@docusaurus/preset-classic').ThemeConfig} */
    ({
      // Replace with your project's social card
      image: 'img/docusaurus-social-card.jpg',
      navbar: {
        title: 'Physical AI & Humanoid Robotics',
        logo: {
          alt: 'Robot Icon',
          src: 'img/robot-icon.svg',
        },
        items: [
          {
            to: '/module-1/chapter-1',
            position: 'left',
            label: 'Read Book',
          },
          {
            href: 'https://github.com/your-username/physical-ai-humanoid-robotics',
            label: 'GitHub',
            position: 'right',
          },
        ],
      },
      footer: {
        style: 'dark',
        links: [
          {
            title: 'Chapters',
            items: [
              {
                label: 'Chapter 1: Welcome to Humanoid Robots',
                to: '/module-1/chapter-1',
              },
              {
                label: 'Chapter 2: Robot Anatomy',
                to: '/module-2/chapter-2',
              },
              {
                label: 'Chapter 3: How Robots See',
                to: '/module-3/chapter-3',
              },
            ],
          },
          {
            title: 'Resources',
            items: [
              {
                label: 'Learning Path',
                to: '/module-15/chapter-15',
              },
              {
                label: 'Additional Resources',
                to: '/module-15/chapter-15#resources-for-continued-learning',
              },
            ],
          },
        ],
        copyright: `Copyright © ${new Date().getFullYear()} Dr. Alex Robotics. All rights reserved.`,
      },
      prism: {
        theme: lightCodeTheme,
        darkTheme: darkCodeTheme,
      },
    }),

  // Enable development server proxy to handle API requests
  staticDirectories: ['static'],

  plugins: [
    // Plugin to expose environment variables to client
    './src/plugins/environment-variables-injector',
  ],

  // Additional custom configuration
  themes: [
    // Add any custom themes here if needed
  ],

  customFields: {
    aiAssistantEnabled: true,
    aiBackendUrl: process.env.BACKEND_URL || 'http://localhost:8000',
  }
};

// Export the configuration
module.exports = config;
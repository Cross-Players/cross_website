import 'dart:developer';

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'components/seo.dart';
import 'data/blog_loader.dart';
import 'data/firebase.dart';
import 'main.server.options.dart';

void main() async {
  Jaspr.initializeApp(
    options: defaultServerOptions,
  );

  String? careersErrorMessage;
  var careerJobs = const <Map<String, String>>[];
  try {
    final loadedJobs = await FirebaseService.instance.loadJobs();
    careerJobs = loadedJobs
        .map((job) => {
              'title': job.title,
              'salary': job.salary,
              'deadlineTime': job.deadlineTime,
              'link': job.link,
            })
        .toList();
  } catch (e) {
    careersErrorMessage = 'Failed to load job listings.';
    log('Error loading jobs: $e');
  }

  // Blog posts are plain files in content/blog/; a malformed one stops the
  // build with a message naming the file.
  final blogPosts = loadBlogPosts();
  final blogTopics = loadBlogTopics();

  runApp(Document(
    title: siteName,
    lang: 'en',
    meta: {'theme-color': '#2F5BFF'},
    styles: [
      css('html, body').styles(
        width: 100.percent,
        minHeight: 100.vh,
        padding: Padding.zero,
        margin: Margin.zero,
        fontFamily: const FontFamily.list(
            [FontFamily('Space Grotesk'), FontFamilies.andaleMono]),
      ),
      css('h1').styles(
        margin: Margin.unset,
        fontSize: 4.rem,
      ),
    ],
    head: [
      // Fonts: connect early and load one stylesheet instead of chained CSS
      // @imports, which block rendering until each one resolves.
      link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
      link(
          rel: 'preconnect',
          href: 'https://fonts.gstatic.com',
          attributes: {'crossorigin': ''}),
      link(
          rel: 'stylesheet',
          href:
              'https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,600;12..96,700&family=Geist:wght@400;500;600&family=Space+Grotesk:wght@400;500;700&display=swap'),
      // Design system for the redesigned pages (`.x-*` classes).
      link(rel: 'stylesheet', href: '/styles/site.css'),
      link(rel: 'manifest', href: '/manifest.json'),
      link(rel: 'icon', href: '/favicon.ico', attributes: {'sizes': '48x48'}),
      link(rel: 'icon', href: '/icons/cross-192.png', type: 'image/png'),
      link(rel: 'apple-touch-icon', href: '/icons/apple-touch-icon.png'),
      // Vercel Web Analytics: cookieless page-view counts, shown on the
      // cross-website project's Analytics tab in Vercel.
      script(
          content:
              'window.va = window.va || function () { (window.vaq = window.vaq || []).push(arguments); };'),
      script(src: '/_vercel/insights/script.js', defer: true),
    ],
    body: App(
      careerJobs: careerJobs,
      careersErrorMessage: careersErrorMessage,
      blogPosts: blogPosts,
      blogTopics: blogTopics,
    ),
  ));
}

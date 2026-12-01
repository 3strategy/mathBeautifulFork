require "nokogiri"

# The Astro development server uses standalone documents. In the combined build,
# give each lesson the same Jekyll layout as a native page.
class AstroLessons < Jekyll::Generator
  priority :high

  def generate(site)
    site.static_files.delete_if do |file|
      next false unless file.relative_path.start_with?("/labs/") && file.extname == ".html"

      doc = Nokogiri::HTML5(File.read(file.path, encoding: "UTF-8"))
      main = doc.at_css("main[data-lab-lesson]")
      next false unless main

      directory = File.dirname(file.relative_path.delete_prefix("/"))
      page = Jekyll::PageWithoutAFile.new(site, site.source, directory, file.name)
      page.data.merge!(
        "layout" => "base",
        "title" => main.at_css("h1").text,
        "share-description" => doc.at_css('meta[name="description"]')["content"],
        "lang" => doc.at_css("html")["lang"],
        "direction" => doc.at_css("html")["dir"],
        "canonical_url" => doc.at_css('link[rel="canonical"]')&.[]("href"),
        "nav-short" => true,
        "render_with_liquid" => false,
        "ext-css" => doc.css('head link[rel="stylesheet"]').map { |link| link["href"] }
      )
      doc.at_css("[data-standalone-header]")&.remove
      page.content = doc.css("head script, head style").map(&:to_html).join + doc.at_css("body").inner_html
      site.pages << page
      true
    end
  end
end

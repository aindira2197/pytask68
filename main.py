class URLParser:
    def __init__(self, url):
        self.url = url
        self.scheme = None
        self.netloc = None
        self.path = None
        self.params = None
        self.query = None
        self.fragment = None

    def parse(self):
        from urllib.parse import urlparse
        parsed_url = urlparse(self.url)
        self.scheme = parsed_url.scheme
        self.netloc = parsed_url.netloc
        self.path = parsed_url.path
        self.params = parsed_url.params
        self.query = parsed_url.query
        self.fragment = parsed_url.fragment
        return self

    def get_scheme(self):
        return self.scheme

    def get_netloc(self):
        return self.netloc

    def get_path(self):
        return self.path

    def get_params(self):
        return self.params

    def get_query(self):
        return self.query

    def get_fragment(self):
        return self.fragment

def main():
    url = "https://www.example.com/path/to/page?param1=value1&param2=value2#fragment"
    parser = URLParser(url)
    parser.parse()
    print("Scheme:", parser.get_scheme())
    print("Netloc:", parser.get_netloc())
    print("Path:", parser.get_path())
    print("Params:", parser.get_params())
    print("Query:", parser.get_query())
    print("Fragment:", parser.get_fragment())

    url2 = "http://example.com"
    parser2 = URLParser(url2)
    parser2.parse()
    print("Scheme:", parser2.get_scheme())
    print("Netloc:", parser2.get_netloc())
    print("Path:", parser2.get_path())
    print("Params:", parser2.get_params())
    print("Query:", parser2.get_query())
    print("Fragment:", parser2.get_fragment())

if __name__ == "__main__":
    main()
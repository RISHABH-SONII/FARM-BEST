enum BaseUrlEnum { staging, admin }

extension BaseUrlEnumTOString on BaseUrlEnum {
  String getBaseUrl() {
    switch (this) {
      case BaseUrlEnum.staging:
        return "http://143.110.183.104:4000/";
        //return "http://staging.bakulfresh.in/";

      case BaseUrlEnum.admin:
        return "http://prod.bakulfresh.in/";
    }
  }
}
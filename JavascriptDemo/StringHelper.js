class StringHelper {
  constructor(value = "") {
    this.value = String(value);
  }

  get() {
    return this.value;
  }

  set(newValue) {
    this.value = String(newValue);
    return this;
  }

  trim() {
    this.value = this.value.trim();
    return this;
  }

  toCamelCase() {
    this.value = this.value
      .toLowerCase()
      .replace(/[-_ ]+([a-z])/g, (_, c) => c.toUpperCase());
    return this;
  }

  reverse() {
    this.value = [...this.value].reverse().join("");
    return this;
  }
    
  length(){
     return this.value.length;
  }
  count(sub) {
      if (!sub) return 0;
      return this.value.split(sub).length - 1;
  }

  isAlpha() {
    return /^[A-Za-z]+$/.test(this.value);
  }

  capitalize() {
      this.value =  this.value.toUpperCase();
      return this
  }
}


globalThis.StringHelper = StringHelper;

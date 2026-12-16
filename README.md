# To-Do-List

Terminal üzerinden çalışan, görevleri `todo_list.yml` dosyasında YAML formatında saklayan basit bir Ruby yapılacaklar listesi uygulamasıdır.

## Gereksinimler

- **Ruby 2.6+** (macOS üzerinde yerleşik gelen Ruby ile doğrudan çalışır; `YAML.safe_load` sayesinde Ruby 3.1+ ile de uyumludur)
- **Harici gem gerekmez:** Uygulama yalnızca Ruby standart kütüphanesinde bulunan `yaml` modülünü kullanır. Herhangi bir `gem install` veya `bundle install` işlemine gerek yoktur.

## Kurulum

1. Ruby'nin kurulu olduğunu doğrulayın:
   ```bash
   ruby -v
   ```
   *(Ruby kurulu değilse macOS'ta `brew install ruby`, Linux'ta paket yöneticiniz veya `rbenv`/`asdf` ile kurabilirsiniz.)*

2. Proje dizinine geçin:
   ```bash
   cd To-Do-List
   ```

## Kullanım

Yeni görev ekleme:
```bash
ruby todo_list.rb -a "Görev içeriği"
```

Görevleri listeleme:
```bash
ruby todo_list.rb -l
```

## Dosya Yapısı

- `todo_list.rb`: Ana uygulama dosyası (`TodoList` ve `Item` sınıfları ile CLI komutları)
- `todo_list.yml`: Görevlerin tarih bilgisiyle birlikte kaydedildiği YAML veri dosyası

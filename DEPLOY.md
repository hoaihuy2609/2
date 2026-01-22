# Hướng Dẫn Deploy Lên Vercel

Tài liệu này hướng dẫn bạn từng bước để deploy dự án React + Vite này lên Vercel.

## Yêu Cầu Trước Khi Bắt Đầu

- Tài khoản GitHub (miễn phí): https://github.com/signup
- Tài khoản Vercel (miễn phí): https://vercel.com/signup

## Bước 1: Đẩy Code Lên GitHub

### 1.1. Tạo Repository Mới Trên GitHub

1. Truy cập https://github.com/new
2. Đặt tên cho repository (ví dụ: `thinghiem-vatly`)
3. Chọn **Public** hoặc **Private** (cả hai đều hoạt động với Vercel)
4. **KHÔNG** chọn "Add a README file" (vì dự án đã có sẵn)
5. Click **Create repository**

### 1.2. Đẩy Code Từ Máy Tính Lên GitHub

Mở terminal/command prompt trong thư mục dự án và chạy các lệnh sau:

```bash
# Khởi tạo Git repository (nếu chưa có)
git init

# Thêm tất cả files vào Git
git add .

# Commit code
git commit -m "Initial commit"

# Thêm remote repository (thay YOUR_USERNAME và YOUR_REPO bằng thông tin của bạn)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git

# Đẩy code lên GitHub
git branch -M main
git push -u origin main
```

> [!TIP]
> Nếu bạn gặp lỗi xác thực, GitHub có thể yêu cầu bạn sử dụng Personal Access Token thay vì mật khẩu. Xem hướng dẫn tại: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/creating-a-personal-access-token

## Bước 2: Deploy Trên Vercel

### 2.1. Import Repository

1. Truy cập https://vercel.com và đăng nhập
2. Click nút **Add New...** → **Project**
3. Click **Import Git Repository**
4. Nếu lần đầu, bạn cần kết nối tài khoản GitHub:
   - Click **Connect GitHub Account**
   - Cho phép Vercel truy cập repositories của bạn
5. Tìm và chọn repository bạn vừa tạo
6. Click **Import**

### 2.2. Cấu Hình Deploy

Vercel sẽ tự động phát hiện cấu hình sau:

- **Framework Preset**: Vite
- **Build Command**: `npm run build`
- **Output Directory**: `dist`
- **Install Command**: `npm install`

> [!IMPORTANT]
> Bạn **KHÔNG CẦN** thay đổi gì cả! Vercel đã tự động cấu hình đúng cho dự án Vite.

### 2.3. Thêm Environment Variables (Nếu Cần)

Nếu dự án của bạn có file `.env.local`, bạn cần thêm các biến môi trường:

1. Trong phần **Environment Variables**, click **Add**
2. Nhập tên biến (ví dụ: `VITE_API_KEY`)
3. Nhập giá trị
4. Click **Add** để thêm biến tiếp theo

> [!NOTE]
> Dự án này có file `.env.local` nhưng chỉ chứa comment. Nếu bạn có API keys hoặc secrets, hãy thêm chúng ở đây.

### 2.4. Deploy!

1. Click nút **Deploy**
2. Đợi khoảng 1-2 phút để Vercel build và deploy
3. Khi hoàn thành, bạn sẽ thấy màn hình chúc mừng với link đến website của bạn!

## Bước 3: Truy Cập Website

Sau khi deploy thành công:

- URL sẽ có dạng: `https://your-project-name.vercel.app`
- Click vào link để xem website của bạn
- Bạn có thể chia sẻ link này với bất kỳ ai!

## Cập Nhật Website (Deploy Lại)

Mỗi khi bạn muốn cập nhật website:

```bash
# Thêm các thay đổi
git add .

# Commit
git commit -m "Mô tả thay đổi của bạn"

# Đẩy lên GitHub
git push
```

Vercel sẽ **TỰ ĐỘNG** phát hiện thay đổi và deploy lại website cho bạn!

## Tùy Chỉnh Domain (Tùy Chọn)

Nếu bạn muốn sử dụng domain riêng (ví dụ: `mywebsite.com`):

1. Vào **Project Settings** → **Domains**
2. Click **Add**
3. Nhập domain của bạn
4. Làm theo hướng dẫn để cấu hình DNS

## Xử Lý Lỗi Thường Gặp

### Lỗi Build Failed

- Kiểm tra xem code có chạy được trên máy local không: `npm run build`
- Xem logs chi tiết trên Vercel để biết lỗi cụ thể
- Đảm bảo tất cả dependencies đã được khai báo trong `package.json`

### Lỗi 404 Khi Refresh Trang

Nếu bạn sử dụng React Router, thêm file `vercel.json` vào root của dự án:

```json
{
  "rewrites": [
    {
      "source": "/(.*)",
      "destination": "/index.html"
    }
  ]
}
```

## Tài Liệu Tham Khảo

- [Vercel Documentation](https://vercel.com/docs)
- [Vite Deployment Guide](https://vitejs.dev/guide/static-deploy.html)
- [GitHub Docs](https://docs.github.com)

---

**Chúc bạn deploy thành công! 🚀**

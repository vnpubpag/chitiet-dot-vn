<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_APA_DN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table style="width:100%; border:0; border-collapse:collapse;">
			  <tr>
				<td style="width:75%;"/>
				<td style="width:25%; text-align:right; vertical-align:top;">
				  <div class="bieu_mau_div">
					<div>
					  <b>
						<xsl:value-of select="$mauTKhai"/>
					  </b>
					  <br/>
					  <span class="mtatentkhai" style="font-size:9pt">
						<xsl:value-of select="$moTaBieuMau"/>
					  </span>
					</div>
				  </div>
				</td>
			  </tr>
			</table>
			<br/>
			<table>
				<tr>
					<td style="width:100%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM
							<br/>Độc lập - Tự do - Hạnh phúc
						</b>
						<br/>────────────
						<br/>
					</td>
				</tr>
				<tr>
					<td style="width:50%;text-align:center"/>
					<td style="width:50%;text-align:center"/>
				</tr>
			</table>
		</div>
		<br/>
	</xsl:template>
	<xsl:template name="tkhaiFooter_01_APA_DN">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<div class="footer_div">
		<table width="100%">
			<tr>
				<td width="50%"/>
				<td width="50%" class="align-c">
					<i>
						Ngày <xsl:value-of select="substring($ttkthue/TKhaiThue/ngayKy, 9, 2)"/>
						tháng <xsl:value-of select="substring($ttkthue/TKhaiThue/ngayKy, 6, 2)"/>
						năm <xsl:value-of select="substring($ttkthue/TKhaiThue/ngayKy, 1, 4)"/>
					</i>
				</td>
			</tr>
			<tr>
				<td width="50%"/>
				<td width="50%" class="align-c">
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<b>NGƯỜI NỘP THUẾ hoặc <br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
						<br/>
						<i>Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</xsl:if>
				</td>
			</tr>
		</table>
	</div>
</xsl:template>
	
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="ttdlythue" select="HSoThueDTu/HSoKhaiThue/TTinChung/DLyThue"/>
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo ……)'"/>
		<style type="text/css">
	span.content-span{
	width: 100%;
    display: inline-block;
        padding: 0px 10px;
    margin-bottom: 0px;
    padding-top: 5px;
    min-height: 24px;
    border-bottom: solid 1px #444;
	}
	.ngay_nhan {
		padding:0px;
		background: white;
		border: 1px solid black;
		width: 20px;
		align: center;
	}
	</style>
	
		<xsl:call-template name="tkhaiHeader_01_APA_DN">
			<xsl:with-param name="mauTKhai" select="'01/APA-ĐN'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>
		
		<div style="width:100%;padding-top: 6pt;text-align:center">
			<b>ĐỀ NGHỊ ÁP DỤNG APA</b>
		</div>
		<div style="width:100%;padding-top: 6pt;text-align:center">Kính gửi: Cục thuế
    </div>
		<br/>
		<div style="padding-top: 5pt">          
      [01] Tên người nộp thuế :  
      <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
		</div>
		<div style="padding-top: 5pt">          
      [02] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
		</div>
		<div style="padding-top: 5pt">          
      [03] Địa chỉ: 
      <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
		</div>
		<div style="padding-top: 5pt">          
      [04] Xã/phường/đặc khu:  
      <xsl:value-of select="$ttkthue/NNT/tenXaNNT"/> 
	            
	  [05] Tỉnh/thành phố: 
	  <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
		</div>
		<div style="padding-top: 5pt">          
      [06] Điện thoại:  
      <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/> 
	            
	  [07] Fax: 
	  <xsl:value-of select="$ttkthue/NNT/faxNNT"/> 
	            
	  [08] Email: 
	  <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
		</div>
		<div style="padding-top: 5pt">          
      Căn cứ Luật Quản lý thuế số 38/2019/QH14 ngày 13/6/2019;
    </div>
		<div style="padding-top: 5pt">          
      Căn cứ Nghị định số 126/2020/NĐ-CP ngày 19/10/2020 của Chính phủ quy định chi tiết một số Điều của Luật Quản lý thuế;
    </div>
		<div style="padding-top: 5pt">          
  Công ty <xsl:value-of select="$ttkthue/NNT/tenNNT"/> nộp hồ sơ:
</div>

<!-- Bỏ padding-top, kéo sát bảng vào -->
<div style="width: 100%; height: 4; padding: 0px 0px 0px 60px !important;">
  <span class="content-span" style="border-bottom:none"> 
    <table style="width: 100%">
      <tr>
        <td><label> </label></td>
        <td class="ngay_nhan">
          <label>
            <xsl:if test="$tkchinh/dn_APA_ChinhThuc = 'true' ">X</xsl:if>
            <xsl:if test="$tkchinh/dn_APA_ChinhThuc = 'false' "> </xsl:if>
          </label>
        </td>
        <td class="align-l">
              Đề nghị áp dụng APA chính thức
          <xsl:if test="$tkchinh/dn_APA_ChinhThuc = 'true'">
            [<xsl:value-of select="$tkchinh/ten_Phuong_Thuc"/>]
          </xsl:if>
        </td>
      </tr>
      <tr>
        <td><label> </label></td>
        <td class="ngay_nhan">
          <label>
            <xsl:if test="$tkchinh/dn_GiaHan_APA = 'true' ">X</xsl:if>
            <xsl:if test="$tkchinh/dn_GiaHan_APA = 'false' "> </xsl:if>
          </label>
        </td>
        <td class="align-l">
             Đề nghị gia hạn APA
          <xsl:if test="$tkchinh/dn_GiaHan_APA = 'true'">
            [<xsl:value-of select="$tkchinh/ten_Phuong_Thuc"/>]
          </xsl:if>
        </td>
      </tr>
      <tr>
        <td><label> </label></td>
        <td class="ngay_nhan">
          <label>
            <xsl:if test="$tkchinh/deNghiSuaDoiAPA = 'true' ">X</xsl:if>
            <xsl:if test="$tkchinh/deNghiSuaDoiAPA= 'false' "> </xsl:if>
          </label>
        </td>
        <td class="align-l">
             Đề nghị sửa đổi APA
          <xsl:if test="$tkchinh/deNghiSuaDoiAPA = 'true'">
            [<xsl:value-of select="$tkchinh/ten_Phuong_Thuc"/>]
          </xsl:if>
        </td>
      </tr>
      <tr>
        <td><label> </label></td>
        <td class="ngay_nhan">
          <label>
            <xsl:if test="$tkchinh/deNghiHuyBoAPA = 'true' ">X</xsl:if>
            <xsl:if test="$tkchinh/deNghiHuyBoAPA= 'false' "> </xsl:if>
          </label>
        </td>
        <td class="align-l">
             Đề nghị hủy bỏ APA
          <xsl:if test="$tkchinh/deNghiHuyBoAPA = 'true'">
            [<xsl:value-of select="$tkchinh/ten_Phuong_Thuc"/>]
          </xsl:if>
        </td>
      </tr>
    </table>
  </span>
</div>

<div style="padding-top: 5pt">          
  đối với giao dịch liên kết sau đây:
</div>

		<div style="padding-top: 5pt">          
      Giao dịch đề nghị áp dụng [09]: <br/>
	  <xsl:for-each select="$tkchinh/GD_DNghi_ApDung/CTiet">
      <div style="padding-left:60pt;">
        <xsl:value-of select="mta_GD_LKet"/> 
		giữa <xsl:value-of select="$ttkthue/NNT/tenNNT"/> 
		và <xsl:value-of select="ben_LKet_TaiNN"/> 
      </div>
    </xsl:for-each>
	  <!--<xsl:value-of select="$tkchinh/mta_GD_LKet"/> giữa <xsl:value-of select="$ttkthue/NNT/tenNNT"/> và <xsl:value-of select="$tkchinh/ben_LKet_TaiNN"/> -->
	            
	  cho giai đoạn <xsl:value-of select="$tkchinh/so_Nam"/> năm bắt đầu từ <xsl:value-of select="ihtkk:stringDatetime($tkchinh/tu_Ngay,'dd/mm/yyyy')"/> 
	  và kết thúc vào <xsl:value-of select="ihtkk:stringDatetime($tkchinh/den_Ngay,'dd/mm/yyyy')"/>
		</div>
		<div style="padding-top: 5pt">          
      Các tài liệu gửi kèm [10]: 
    </div>
		<xsl:for-each select="$tkchinh/Tlieu_DinhKem/CTiet">
  <div style="padding-left:60pt;">
				<xsl:value-of select="position()"/>. 
    <xsl:value-of select="ten_TaiLieu"/>
			</div>
		</xsl:for-each>
		
		<xsl:choose>
  <!-- Nhánh đơn phương -->
  <xsl:when test="$tkchinh/ma_Phuong_Thuc = 1">
     <!-- Không xuất ra nội dung -->
  </xsl:when>

  <!-- Nhánh song phương / đa phương -->
  <xsl:when test="$tkchinh/ma_Phuong_Thuc = 2 or $tkchinh/ma_Phuong_Thuc = 3">
	<div style="padding-top: 5pt">          
      Căn cứ Hiệp định thuế giữa Việt Nam và <xsl:value-of select="$tkchinh/dtac_Ky_HDThue"/>
	</div>
    <div style="padding-top: 5pt">          
      Công ty <xsl:value-of select="$ttkthue/NNT/tenNNT"/> đề nghị cơ quan thuế tiến hành thủ tục Thỏa thuận song phương (MAP) theo quy định 
      tại Điều <xsl:value-of select="$tkchinh/qd_Tai_Dieu"/> và các điều khoản khác của Hiệp định thuế giữa Việt Nam và <xsl:value-of select="$tkchinh/dtac_Ky_HDThue"/> 
      nêu trên liên quan đến đề nghị áp dụng APA
       <xsl:value-of select="$tkchinh/ten_Phuong_Thuc"/>
      giữa <xsl:value-of select="$ttkthue/NNT/tenNNT"/> và <xsl:value-of select="$tkchinh/ben_LKet_TaiNN"/>, cụ thể như sau:
    </div>
    <div style="padding-top: 5pt">          
      1. Lý do đề nghị áp dụng APA song phương hoặc đa phương: <xsl:value-of select="$tkchinh/ly_Do_DNAD"/>
    </div>
    <div style="padding-top: 5pt">          
      2. Tóm tắt nội dung mô tả về lý do cần trợ giúp: <xsl:value-of select="$tkchinh/tom_Tat_Ly_Do"/>
    </div>
    <div style="padding-top: 5pt">          
      3. Tiến trình đề nghị áp dụng APA song phương của <xsl:value-of select="$tkchinh/ben_LKet_TaiNN"/> tại <xsl:value-of select="$tkchinh/dtac_Ky_HDThue"/>.
    </div>
    <div style="padding-top: 5pt">          
      Ý kiến của cơ quan thuế nước, vùng lãnh thổ ký Hiệp định thuế về các vấn đề liên quan tới APA được đề xuất (nếu có):
      <xsl:value-of select="$tkchinh/y_Kien"/>
    </div>
    <div style="padding-top: 5pt">          
      4. Tài liệu gửi kèm khác (nếu có).
    </div>
    <xsl:for-each select="$tkchinh/Tlieu_DinhKem_Khac/CTiet[ten_TaiLieu and normalize-space(ten_TaiLieu)!='']">
	  <div style="padding-left:60pt;">
		<xsl:value-of select="position()"/>. <xsl:value-of select="ten_TaiLieu"/>
	  </div>
	</xsl:for-each>
  </xsl:when>
</xsl:choose>

		<div style="padding-top: 5pt">          
      Công ty <xsl:value-of select="$ttkthue/NNT/tenNNT"/> xin cam đoan tất cả thông tin đã khai trong Đơn này và Hồ sơ đề nghị áp dụng APA chính thức là đúng và chịu trách nhiệm trước pháp luật về thông tin đã khai./.
    </div>
	
	
		<xsl:call-template name="tkhaiFooter_01_APA_DN"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>
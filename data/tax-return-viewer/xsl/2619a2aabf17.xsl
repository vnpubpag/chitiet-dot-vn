<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
  <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_31_DKT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:75%;text-align:center"/>
					<td style="width:25%;vertical-align:top;" align="top">
						<div class="bieu_mau_div">
							<div>
				  Mẫu số: 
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
					<td style="width:50%;text-align:center">
						<b>
							<xsl:value-of select="$ttkthue/tenNNT"/>
						</b>
						<br/>────────────
						<br/>
					</td>
					<td style="width:50%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM
							<br/>Độc lập - Tự do - Hạnh phúc
						</b>
						<br/>────────────
						<br/>
					</td>
				</tr>
				<tr>
					<td style="width:50%;text-align:center">
						<xsl:if test="$tkchinh/so">
				Số: 
							<xsl:value-of select="$tkchinh/so"/>
						</xsl:if>
					</td>
					<td style="width:50%;text-align:center">
						<i>
						Ngày <xsl:value-of select="substring($ttkthue/ngayKy, 9, 2)"/>
						tháng <xsl:value-of select="substring($ttkthue/ngayKy, 6, 2)"/>
						năm <xsl:value-of select="substring($ttkthue/ngayKy, 1, 4)"/>
						</i>
					</td>
				</tr>
			</table>
		</div>
		<br/>
	</xsl:template>
  <xsl:template name="tkhaiFooter_30_31_DK_TCT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/>
	<div class="footer_div">
    <table style="width:100%; table-layout:fixed;">
       <tr>
          <!-- Nhân viên đại lý thuế -->
          <td style="width:50%; vertical-align:top; text-align:left;">
             <b>NGƯỜI TRỰC TIẾP THỰC HIỆN<br/> DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b><br/>
             Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/><br/>
             Chứng chỉ nghiệp vụ chuyên môn về thuế số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
          </td>

          <!-- Người nộp thuế -->
          <td style="width:50%; vertical-align:top; text-align:center;">
             <xsl:if test="$kskthue/ngayKy">
                <b>NGƯỜI NỘP THUẾ hoặc</b>
                <br/>
                <b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b><br/>
                <i>(Ký, ghi rõ họ, tên và đóng dấu)</i>
             </xsl:if>
          </td>
       </tr>
    </table>
    <br/>
</div>
</xsl:template>    
   

  <xsl:template match="/">
    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>	
	<xsl:variable name="ttdlythue" select="HSoThueDTu/HSoKhaiThue/TTinChung/DLyThue"/>	
    <xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
    <xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 90/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>

    <xsl:call-template name="tkhaiHeader_31_DKT">
      <xsl:with-param name="mauTKhai" select="'31/ĐKT'"/>
      <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
    </xsl:call-template>
		
    <div style="width:100%;padding-top: 6pt;text-align:center"> <b>VĂN BẢN</b></div>
    <div style="width:100%;padding-top: 0pt;text-align:center"><b>Đăng ký hủy chuyển địa điểm</b><br/>────────────<br/></div><br/>
		
    <div style="width:100%;padding-top: 6pt;text-align:center">Kính gửi: 
      <xsl:value-of select="$ttkthue/tenCQTQuanLy"/>
    </div><br/>
		
    <div style="padding-top: 5pt">          
      1. Tên người nộp thuế <i>(ghi theo đăng ký thuế)</i>:  
      <xsl:value-of select="$ttkthue/tenNNT"/>
    </div>
		
    <div style="padding-top: 5pt">          
      2. Mã số thuế: <xsl:value-of select="$ttkthue/mst"/>
    </div>
		
    <div style="padding-top: 5pt">          
      3. Địa chỉ trụ sở <i>(ghi theo địa chỉ trụ sở của tổ chức đã đăng ký thuế)</i>: 
	  <xsl:value-of select="$tkchinh/diaChiTSChinh/soNha"/>, <xsl:value-of select="$tkchinh/diaChiTSChinh/tenPhuong"/>, <xsl:value-of select="$tkchinh/diaChiTSChinh/tenTinh"/>
    </div>
		
    
	    
    <div style="padding-top: 5pt">          
      4. Thông tin tổ chức, cá nhân cung cấp dịch vụ làm thủ tục về thuế (nếu có): 
    </div>
    <div style="padding-top: 5pt">                    
      a) Tên: <xsl:value-of select="$ttdlythue/tenDLyThue"/>
    </div>		
    <div style="padding-top: 5pt">                    
      b) Mã số thuế: <xsl:value-of select="$ttdlythue/mstDLyThue"/>
    </div>
    <div style="padding-top: 5pt">                    
      c) Hợp đồng dịch vụ làm thủ tục về thuế: Số: <xsl:value-of select="$ttdlythue/soHDongDLyThue"/>
                  
	  ngày: <xsl:value-of select="ihtkk:stringDatetime($ttdlythue/ngayKyHDDLyThue,'dd/mm/yyyy')"/>
    </div>
		
    <div style="padding-top: 5pt">          
      5. Hồ sơ chuyển địa điểm dẫn đến thay đổi cơ quan thuế quản lý nộp cho cơ quan thuế ngày 
      <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_NopHSChuyenDiaDiemDi,'dd/mm/yyyy')"/>, 
      mã giao dịch điện tử <i>(nếu có)</i> số: <xsl:value-of select="$tkchinh/maGiaoDichDT"/>
    </div>
    <div style="padding-top: 5pt">          
      6. Lý do đề nghị hủy chuyển địa điểm: <xsl:value-of select="$tkchinh/lyDoDNHuyChuyenDD"/>
    </div>
		
    <div style="padding-top: 5pt;text-align:justify">          
      Người nộp thuế cam kết về tính chính xác, trung thực và hoàn toàn chịu trách nhiệm trước pháp luật về nội dung của văn bản này./.
    </div>
		
    <xsl:call-template name="tkhaiFooter_30_31_DK_TCT"/>
    <table style="page-break-inside: avoid;">
      <tr>
        <td><div id="sigDiv"/></td>
      </tr>
    </table>
  </xsl:template>		
</xsl:stylesheet>
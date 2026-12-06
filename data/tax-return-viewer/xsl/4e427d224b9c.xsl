<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-BienLaiTT303_1">
		<div class="header_div">
		<div align="center"><b>THÔNG BÁO</b></div>
		<div align="center"><b><xsl:value-of select="$ttkthue/TKhaiThue/tenTKhai"/></b></div>
		<br/>
		<br/>
		<div align="left"><b>          1.	Tên cơ quan phát hành biên lai: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/></div>
		<div align="left"><b>          2.	Mã số thuế (nếu có): </b><xsl:value-of select="$ttkthue/NNT/mst"/></div>
		<div align="left"> <b>          3.	Địa chỉ trụ sở chính:  </b><xsl:value-of select="$ttkthue/NNT/dchiNNT"/></div>
		
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_BienLaiTT303">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<div class="footer_div">
	  <br/>
		<table>
		   <tr>
		    <td width="10%"/>
		    <td width="40%"/>
			<td class="align-c"><i> Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i></td>
		    </tr> 
		    
			<tr>
				<td width="10%"/>
				<td width="40%" class="align-c"><b/></td>
				<td class="align-c"><b>THỦ TRƯỞNG ĐƠN VỊ</b></td>
			</tr>
			<tr>
			     <td width="10%"/>
				<td width="40%" class="align-c"><br/> <br/></td>
				<td class="align-c"><i>(Ký, đóng dấu và ghi rõ họ, tên)</i></td>
			</tr>

		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	
        <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<!--<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 303/2016/TT-BTC ngày 15/11/2016 của Bộ Tài chính'" /> -->
		 <xsl:call-template name="tkhaiHeader-BienLaiTT303_1">
		<!--<xsl:with-param name="mauTKhai"   select="'TB01/AC'"/>
		
	<xsl:with-param name="moTaBieuMau"   select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK"   select="' '"/> -->
	  </xsl:call-template>
	  <br/>
	  <div>          Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayThangNam,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayThangNam,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayThangNam,'yyyy')"/>, (cơ quan thu phí, lệ phí) đã có 
 thông báo phát hành biên lai. Nay (cơ quan thu phí, lệ phí) đăng ký thông tin thay đổi như sau:
</div>
<br/>
		<div class="ndungtkhai_div">
            <div class="content">
            <table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT </b></td>
							<td class="align-c"><b>Thông tin thay đổi</b></td>
							<td class="align-c"><b>Thông tin cũ</b></td>
							<td class="align-c"><b>Thông tin mới</b></td>
						</tr>
					
					          <xsl:for-each select="$tkchinh/BienLai/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ttinThayDoi"/></td>
								<td class="align-l"><xsl:value-of select="tTinCu"/></td>
								<td class="align-l"><xsl:value-of select="tTinMoi"/></td>
							</tr>
						</xsl:for-each>
			</table>
			<br/>
			<div>          <b>4. Tên cơ quan thuế tiếp nhận thông báo</b>: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/></div>

<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  		
	    <xsl:call-template name="tkhaiFooter_BienLaiTT303"/> 
<div id="sigDiv"/>
</td>
</tr>
</table>		
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>
<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_01_CCTT_TB">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td colspan="2" align="right">
					<div/>
					<div class="bieu_mau_div" style="width: 32%; float: right;">
						<div>Mẫu số: <b>01/CCTT-TB</b>
								<!-- <xsl:value-of select="$mauTBao"/> -->
							 <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>
                           ) </span>
                            
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						CỤC THUẾ<br/>
						 _______________<br/></div>
						 <div class="align-c">Số: <xsl:value-of select="TBao/STBao/So"/>
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'dd')"/> 
					tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'mm')"/>
					năm <xsl:value-of select="ihtkk:stringDatetime(TBao/STBao/NTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr> 
				<tr>
					<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b><xsl:value-of select="TBao/DLTBao/Ten"/></b>
					</td>
				</tr>

	<br/>
		<tr>
			<td colspan="2" align="center">Kính gửi: 
			   <xsl:value-of select="TBao/DLTBao/TNNT"/>
			 (MST: <xsl:value-of select="TBao/DLTBao/MST"/> )</td>
		</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBao/DLTBao"/>
		<xsl:variable name="NNhanTBaoThue" select="TBao/DLTBao/TNNT"/>
<!-- 		<xsl:variable name="ndungTBao" select='TBaoThueDTu/TBaoThue/NDungTBao' /> -->
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Nghị định 70/2025/NĐ-CP ngày 20 tháng 3 năm 2025 của Bộ trưởng Bộ Tài chính'"/>
<style type="text/css">
table.center {
  margin-left: auto; 
  margin-right: auto;
}
</style>
		<xsl:call-template name="tbaoHeader_01_CCTT_TB">
			<xsl:with-param name="mauTBao" select="'01/CCTT-TB'"/>
			<xsl:with-param name="soTBao" select="$tbThue/So"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/Ten"/>

		</xsl:call-template>
		<br/>
			    <div>          Sau khi nhận được đề nghị đăng ký mới hoặc bổ sung nội 
						dung cung cấp thông tin/tài khoản truy cập hóa đơn điện tử, , chứng từ điện tử số 
						<xsl:value-of select="TBao/DLTBao/SDKy"/>, 
					   ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/NDKy,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/NDKy,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/NDKy,'yyyy')"/>
				</div>
				<div>          Tên cơ quan: <xsl:value-of select="TBao/DLTBao/TCQ"/></div>
				<div>          Địa chỉ liên hệ: <xsl:value-of select="TBao/DLTBao/DCLHe"/></div>
				<div>          Đầu mối liên hệ:</div>
				<div>          Điện thoại: <xsl:value-of select="TBao/DLTBao/DCLHe"/></div>
				<div>          Thư điện tử <xsl:value-of select="TBao/DLTBao/DCLHe"/></div>

	<xsl:if test="TBao/DLTBao/TTXNCQT='1'">
			    <div>          
				Tổng cục Thuế thông báo tiếp nhận đề nghị đăng ký mới hoặc bổ sung nội dung cung cấp thông tin/tài khoản truy cập hóa đơn điện tử, chứng từ điện tử.
				</div>
	</xsl:if>
	<xsl:if test="TBao/DLTBao/TTXNCQT='2'">
			    <div>          
				Tổng cục Thuế thông báo không tiếp nhận đề nghị đăng ký mới hoặc bổ sung nội dung cung cấp thông tin/tài khoản truy cập hóa đơn điện tử, chứng từ điện tử.
				</div>
				<div>          Lý do: <xsl:value-of select="TBao/DLTBao/DSLDKCNhan/LDo/MTa"/></div>
	</xsl:if>
	
			<div>          Tổng cục Thuế thông báo để quý cơ quan được biết./.</div><br/>		

		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>			
	</xsl:template>		
</xsl:stylesheet>
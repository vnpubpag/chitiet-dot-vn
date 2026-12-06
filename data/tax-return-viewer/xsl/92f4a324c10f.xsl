<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_01_TB_SSDT_TT91">	
	<xsl:param name="soTBao" select="TBTNhan/STBao/So"/>
	<xsl:param name="ngayTBao" select="TBTNhan/STBao/NTBao"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td colspan="2" align="right">
					<div/>
					<div class="bieu_mau_div" style="width: 32%; float: right;">
						<div>Mẫu số: <b>01/TB-SSĐT</b>	<br/>											
						<span class="mtatentkhai" style="font-size:9pt">(Kèm theo Thông tư số 91/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính) </span>
						</div>
						<br/>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
						 _______________<br/></div>
						 <div class="align-c">Số: <xsl:value-of select="$soTBao"/>
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i>Hà Nội, ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> 
					tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/>
					năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
		
			<tr>
				<td colspan="2" align="center">
					<br/>
					<b>THÔNG BÁO</b><br/>
				<b> Về việc tiếp nhận và kết quả xử lý về việc hóa đơn điện tử/chứng từ điện tử đã lập sai</b>
				</td>
			</tr>		
		
		<tr>
		 	<td colspan="2" align="center"><br/>Kính gửi: 
			<xsl:value-of select="TBTNhan/DLTBao/TNNT"/> <br/>
			 Mã số thuế: <xsl:value-of select="TBTNhan/DLTBao/MST"/> </td>
		</tr>  
								
		</tbody>
	</table>
</xsl:template>
<!-- <xsl:include href="../include/TBaoFooter.xsl"/>    -->

	<xsl:template match="/">	
	
<style type="text/css">
table.center {
  margin-left: auto; 
  margin-right: auto;
}
</style>
		<xsl:call-template name="tbaoHeader_01_TB_SSDT_TT91">
			
		</xsl:call-template>  
		<br/>
		
			
<div>          Sau khi xem xét Thông báo hóa đơn điện tử/chứng từ điện tử đã lập sai 
	ngày <xsl:value-of select="ihtkk:stringDatetime(TBTNhan/DLTBao/NTBNNT,'dd')"/>  
	tháng <xsl:value-of select="ihtkk:stringDatetime(TBTNhan/DLTBao/NTBNNT,'mm')"/> 
	năm <xsl:value-of select="ihtkk:stringDatetime(TBTNhan/DLTBao/NTBNNT,'yyyy')"/> của:
					  </div>
						<div>           Người nộp thuế: <xsl:value-of select="TBTNhan/DLTBao/TNNT"/> </div>
						<div>           Mã số thuế: <xsl:value-of select="TBTNhan/DLTBao/MST"/></div>
						<div>           Cơ quan thuế thông báo tiếp nhận hóa đơn điện tử/chứng từ điện tử đã lập sai. </div>
						<div>           Cơ quan Thuế đã tiếp nhận Thông báo hóa đơn điện tử/chứng từ điện tử đã lập sai 
						ngày <xsl:value-of select="ihtkk:stringDatetime(TBTNhan/DLTBao/NTBNNT,'dd')"/>  
						tháng <xsl:value-of select="ihtkk:stringDatetime(TBTNhan/DLTBao/NTBNNT,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime(TBTNhan/DLTBao/NTBNNT,'yyyy')"/> của quý công ty.
						</div>							
	
			<div>           <xsl:value-of select="TBTNhan/DLTBao/TCQT"/> thông báo để <xsl:value-of select="TBTNhan/DLTBao/TNNT"/> được biết và thực hiện.</div> 
				<div>           Mã hồ sơ: <xsl:value-of select="TBTNhan/DLTBao/MHSo"/></div>
			
        
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>			
	</xsl:template>		
</xsl:stylesheet>
<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_107_TB_BSTT_NNT_TT91">	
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
						<div>Mẫu số: <b>01/TB-BSTT-NNT</b>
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
						<b><xsl:value-of select="TBao/DLTBao/TCQTCTren"/></b><br/>
						<b><xsl:value-of select="TBao/DLTBao/TCQT"/></b><br/>
						 _______________<br/>
					</div>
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
				<b>Về việc giải trình, bổ sung thông tin, tài liệu</b>
				</td>
			</tr>

		<tr>
			<td colspan="2" align="l">                                                            Kính gửi: 
			   <xsl:value-of select="TBao/DLTBao/TNNT"/>
			</td>
		</tr>
		<tr>
			<td colspan="2" align="l">                                                            Mã số thuế: 
			    <xsl:value-of select="TBao/DLTBao/MST"/></td>
		</tr>

		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBao/DLTBao"/>
		<xsl:variable name="NNhanTBaoThue" select="TBao/DLTBao/TNNT"/>
<!-- 		<xsl:variable name="ndungTBao" select='TBaoThueDTu/TBaoThue/NDungTBao' /> -->
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 91/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
<style type="text/css">
table.center {
  margin-left: auto; 
  margin-right: auto;
}
</style>
		<xsl:call-template name="tbaoHeader_107_TB_BSTT_NNT_TT91">
			<xsl:with-param name="mauTBao" select="'01/TB-BSTT-NNT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/So"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/Ten"/>

		</xsl:call-template>
		<br/>
		
		<div>          Căn cứ quy định của pháp luật thuế hiện hành về trách nhiệm của người nộp thuế trong việc cung cấp thông tin theo yêu cầu của cơ quan quản lý thuế;</div>
		<div>          Để làm rõ các nội dung:</div><br/>
			<table class="tkhai_table">
						<tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Nội dung</b></td>
							<td class="align-c"><b>Hồ sơ thuế</b></td>
							<td class="align-c"><b>Loại kỳ tính thuế</b></td>
							<td class="align-c"><b>Kỳ tính thuế</b></td>				   						   						   						   						   
						 </tr>
				<xsl:for-each select="TBao/DLTBao/DSNDGTBSung/NDGTBSung">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-l"><xsl:value-of select="NDung"/></td>
								  <td class="align-l"><xsl:value-of select="HSThue"/></td>
								  <td class="align-l"><xsl:value-of select="LKTThue"/></td>
								  <td class="align-l"><xsl:value-of select="KTThue"/></td>
								 </tr>
				</xsl:for-each>
			</table>
			<br/>
		<div>          Về việc giải trình, bổ sung thông tin, tài liệu trong hồ sơ: 
		<xsl:value-of select="TBao/DLTBao/MHSo"/></div>
		<div>          <xsl:value-of select="TBao/DLTBao/TCQT"/> 
		đề nghị  <xsl:value-of select="TBao/DLTBao/TNNT"/> giải trình và bổ sung thông tin, tài liệu sau đây:</div><br/>
			<table class="tkhai_table">
						<tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Nội dung</b></td>
							<td class="align-c"><b>Hồ sơ thuế</b></td>
							<td class="align-c"><b>Loại kỳ tính thuế</b></td>
							<td class="align-c"><b>Kỳ tính thuế</b></td>	
							<td class="align-c"><b>Thông tin tài liệu</b></td>
						</tr>
				<xsl:for-each select="TBao/DLTBao/DSNDGTBSung/NDGTBSung">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
									<td class="align-c"><xsl:value-of select="$currentRows1"/></td>
									<td class="align-l"><xsl:value-of select="NDung"/></td>
								  <td class="align-l"><xsl:value-of select="HSThue"/></td>
								  <td class="align-l"><xsl:value-of select="LKTThue"/></td>
								  <td class="align-l"><xsl:value-of select="KTThue"/></td>
								  <td class="align-l"><xsl:value-of select="TTTLieu"/></td>
								 </tr>
				</xsl:for-each>
			</table>
			<br/>
		<div>          Văn bản giải trình, thông tin, tài liệu bổ sung gửi về cơ quan quản lý thuế 
		<xsl:value-of select="TBao/DLTBao/TCQT"/> 
		trước 23 giờ 59 phút 59 giây ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/THGTBSung,'dd')"/> 
					tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/THGTBSung,'mm')"/>
					năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/THGTBSung,'yyyy')"/></div>
		<div>          Nếu có vướng mắc, đề nghị người nộp thuế liên hệ với cơ quan quản lý thuế <xsl:value-of select="TBao/DLTBao/TCQT"/> 
			theo số điện thoại: <xsl:value-of select="TBao/DLTBao/DTCQT"/> địa chỉ: <xsl:value-of select="TBao/DLTBao/DCCQT"/>.</div>		
		<div>          <xsl:value-of select="TBao/DLTBao/TCQT"/> thông báo để <xsl:value-of select="TBao/DLTBao/TNNT"/> được biết và thực hiện./.</div>
		<br/>
		<table style="page-break-inside: avoid;" width="100%">
		    <tr>
				<td class="align-l">
					<div><b>Nơi nhận:</b></div>
					<div>- Như trên;</div>
					<div>- Lưu VT;</div>
				</td>
				<td width="35%" class="align-c">
					<b>CƠ QUAN THUẾ</b><br/>
					<b>THỦ TRƯỞNG CƠ QUAN THUẾ</b>
					<br/>
					<i>(Chữ ký số)</i>
				</td>
			</tr>
			<tr>
			    <td width="50%">   </td>
				<td class="align-r" colspan="2">
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>			
	</xsl:template>		
</xsl:stylesheet>
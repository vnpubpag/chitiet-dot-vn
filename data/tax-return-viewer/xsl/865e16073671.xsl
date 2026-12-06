<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzẩảàèìòùáéíóúýâêîỉôûãñõäëïöüÿåæœçđøẵặằắậầấụờớợựừứệềếễọộồốịỳủơổỗ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZẨẢÀÈÌÒÙÁÉÍÓÚÝÂÊÎỈÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẴẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔỖ'"/><xsl:template name="tbaoHeader_103_TB_KTDT_TT91">	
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
						<div>Mẫu số: <b>01/TB-ĐKĐT</b>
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
					<!-- <div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						<b>CỤC THUẾ </b><br/>
						 _______________<br/>
					</div> -->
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
		<!--Đối với tờ khai 01/KĐTĐ_HĐĐT-->
		<xsl:if test="TBao/DLTBao/HTDKy='1'">	
			<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc chấp nhận đăng ký sử dụng hóa đơn điện tử'"> 
				<tr>
					<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>Về việc chấp nhận đăng ký sử dụng hóa đơn điện tử</b>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc không chấp nhận đăng ký sử dụng hóa đơn điện tử'"> 
				<tr>
					<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>Về việc không chấp nhận đăng ký sử dụng hóa đơn điện tử</b>
					</td>
				</tr>
			</xsl:if>
		</xsl:if>
		<xsl:if test="TBao/DLTBao/HTDKy='2'">	
			<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc chấp nhận thay đổi thông tin sử dụng hóa đơn điện tử'"> 
				<tr>
					<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>Về việc chấp nhận thay đổi thông tin sử dụng hóa đơn điện tử</b>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc không chấp nhận thay đổi thông tin sử dụng hóa đơn điện tử'"> 
				<tr>
					<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>Về việc không chấp nhận thay đổi thông tin sử dụng hóa đơn điện tử</b>
					</td>
				</tr>
			</xsl:if>
		</xsl:if>
		<!--Đối với tờ khai 01/KĐTĐ_CTĐT-->
		<xsl:if test="TBao/DLTBao/HTDKy='1'">	
			<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc chấp nhận đăng ký sử dụng chứng từ điện tử'"> 
				<tr>
					<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>Về việc chấp nhận đăng ký sử dụng chứng từ điện tử</b>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc không chấp nhận đăng ký sử dụng chứng từ điện tử'"> 
				<tr>
					<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>Về việc không chấp nhận đăng ký sử dụng chứng từ điện tử</b>
					</td>
				</tr>
			</xsl:if>
		</xsl:if>
		<xsl:if test="TBao/DLTBao/HTDKy='2'">	
			<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc chấp nhận thay đổi thông tin sử dụng chứng từ điện tử'"> 
				<tr>
					<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>Về việc chấp nhận thay đổi thông tin sử dụng chứng từ điện tử</b>
					</td>
				</tr>
			</xsl:if>
			<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc không chấp nhận thay đổi thông tin sử dụng chứng từ điện tử'"> 
				<tr>
					<td colspan="2" align="center">
					<br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b>Về việc không chấp nhận thay đổi thông tin sử dụng chứng từ điện tử</b>
					</td>
				</tr>
			</xsl:if>
		</xsl:if>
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
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 91/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
<style type="text/css">
table.center {
  margin-left: auto; 
  margin-right: auto;
}
</style>
		<xsl:call-template name="tbaoHeader_103_TB_KTDT_TT91">
			<xsl:with-param name="mauTBao" select="'01/TB-ĐKĐT'"/>
			<xsl:with-param name="soTBao" select="$tbThue/So"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NTBao"/>
		  <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="motaTBao" select="$tbThue/Ten"/>

		</xsl:call-template>
		<br/>
	<!--Doi voi to 1/DKTD-HDDT-->
	<xsl:if test="TBao/DLTBao/HTDKy='1'">
		<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc chấp nhận đăng ký sử dụng hóa đơn điện tử'"> 
		

			    <div>          Sau khi xem xét tờ khai đăng ký sử dụng hóa đơn điện tử 
					   ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'yyyy')"/>.
				</div>
				<div>          
				Cơ quan thuế thông báo chấp nhận đề nghị đăng ký sử dụng hóa đơn điện tử của đơn vị.</div>
				<div>          
				Tài khoản đã được gửi đến hộp thư điện tử của người nộp thuế/điện thoại liên hệ, đề nghị người nộp thuế thực hiện khai báo các thông tin liên quan theo nội dung hướng dẫn của cơ quan thuế tại thư điện tử này.</div>
		
		</xsl:if>
		<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc không chấp nhận đăng ký sử dụng hóa đơn điện tử'"> 
		

			    <div>          Sau khi xem xét tờ khai đăng ký sử dụng hóa đơn điện tử 
					   ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'yyyy')"/>.
				</div>
				<div>          
				Cơ quan thuế thông báo không chấp nhận đề nghị đăng ký sử dụng hóa đơn điện tử của đơn vị.</div>
				<div>          
				Cơ quan thuế không chấp nhận người nộp thuế đăng ký sử dụng hóa đơn điện tử).
				<br/>
				Lý do: <xsl:value-of select="TBao/DLTBao/DSLDKCNhan/LDo/MTa"/>.</div>
		</xsl:if>
		
	</xsl:if>
	<xsl:if test="TBao/DLTBao/HTDKy='2'">
		<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc chấp nhận thay đổi thông tin sử dụng hóa đơn điện tử'"> 
		

			    <div>          Sau khi xem xét tờ khai thay đổi thông tin sử dụng hóa đơn điện tử 
					   ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'yyyy')"/>.
				</div>
				<div>          
				Cơ quan thuế thông báo chấp nhận đề nghị thay đổi thông tin sử dụng hóa đơn điện tử của đơn vị.</div>
				<div>          
				Tài khoản đã được gửi đến hộp thư điện tử của người nộp thuế/điện thoại liên hệ, đề nghị người nộp thuế thực hiện khai báo các thông tin liên quan theo nội dung hướng dẫn của cơ quan thuế tại thư điện tử này.</div>
		
		</xsl:if>
		<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc không chấp nhận thay đổi thông tin sử dụng hóa đơn điện tử'"> 
		

			    <div>          Sau khi xem xét tờ khai thay đổi thông tin sử dụng hóa đơn điện tử 
					   ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'yyyy')"/>.
				</div>
				<div>          
				Cơ quan thuế thông báo không chấp nhận đề nghị thay đổi thông tin sử dụng hóa đơn điện tử của đơn vị.</div>
				<div>          
				Cơ quan thuế không chấp nhận người nộp thuế thay đổi thông tin sử dụng hóa đơn điện tử). Lý do: <xsl:value-of select="TBao/DLTBao/DSLDKCNhan/LDo/MTa"/>.</div>
		</xsl:if>
		
	</xsl:if>
	<!--Doi voi to 1/DKTD-CTDT-->
	<xsl:if test="TBao/DLTBao/HTDKy='1'">
		<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc chấp nhận đăng ký sử dụng chứng từ điện tử'"> 
			    <div>          Sau khi xem xét tờ khai đăng ký sử dụng chứng từ điện tử 
					   ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'yyyy')"/>.
				</div>
				<div>          
				Cơ quan thuế thông báo chấp nhận đề nghị đăng ký sử dụng chứng từ điện tử của đơn vị.</div>
				<div>          
				Tài khoản đã được gửi đến hộp thư điện tử của người nộp thuế/điện thoại liên hệ, đề nghị người nộp thuế thực hiện khai báo các thông tin liên quan theo nội dung hướng dẫn của cơ quan thuế tại thư điện tử này.</div>
		</xsl:if>
		<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc không chấp nhận đăng ký sử dụng chứng từ điện tử'"> 
			    <div>          Sau khi xem xét tờ khai đăng ký sử dụng chứng từ điện tử 
					   ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'yyyy')"/>.
				</div>
				<div>          
				Cơ quan thuế thông báo không chấp nhận đề nghị đăng ký sử dụng chứng từ điện tử của đơn vị.</div>
				<div>          
				Cơ quan thuế không chấp nhận người nộp thuế đăng ký sử dụng chứng từ điện tử).
				<br/>
				Lý do: <xsl:value-of select="TBao/DLTBao/DSLDKCNhan/LDo/MTa"/>.</div>
		</xsl:if>
	</xsl:if>
	<xsl:if test="TBao/DLTBao/HTDKy='2'">
		<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc chấp nhận thay đổi thông tin sử dụng chứng từ điện tử'"> 
			    <div>          Sau khi xem xét tờ khai thay đổi thông tin sử dụng chứng từ điện tử 
					   ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'yyyy')"/>.
				</div>
				<div>          
				Cơ quan thuế thông báo chấp nhận đề nghị thay đổi thông tin sử dụng chứng từ điện tử của đơn vị.</div>
				<div>          
				Tài khoản đã được gửi đến hộp thư điện tử của người nộp thuế/điện thoại liên hệ, đề nghị người nộp thuế thực hiện khai báo các thông tin liên quan theo nội dung hướng dẫn của cơ quan thuế tại thư điện tử này.</div>
		</xsl:if>
		<xsl:if test="TBao/DLTBao/Ten='Thông báo về việc không chấp nhận thay đổi thông tin sử dụng chứng từ điện tử'"> 
			    <div>          Sau khi xem xét tờ khai thay đổi thông tin sử dụng chứng từ điện tử 
					   ngày <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'dd')"/> 
					  tháng <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'mm')"/> 
					  năm <xsl:value-of select="ihtkk:stringDatetime(TBao/DLTBao/Ngay,'yyyy')"/>.
				</div>
				<div>          
				Cơ quan thuế thông báo không chấp nhận đề nghị thay đổi thông tin sử dụng chứng từ điện tử của đơn vị.</div>
				<div>          
				Cơ quan thuế không chấp nhận người nộp thuế thay đổi thông tin sử dụng chứng từ điện tử). Lý do: <xsl:value-of select="TBao/DLTBao/DSLDKCNhan/LDo/MTa"/>.</div>
		</xsl:if>
		
	</xsl:if>

			<div>          <xsl:value-of select="TBao/DLTBao/TCQTCTren"/> thông báo để <xsl:value-of select="TBao/DLTBao/TNNT"/> biết và thực hiện./.</div><br/>		

		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>			
	</xsl:template>		
</xsl:stylesheet>
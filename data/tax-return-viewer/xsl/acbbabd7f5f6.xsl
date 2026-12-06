<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_01_CCTT_DK_TT91">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="moTaBieuMau"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						<br/>
						<b><xsl:value-of select="TKhai/DLTKhai/TTChung/CQTQLy"/></b><br/>
						 _______________<br/>
					</div>
					<div class="align-c">Số: <xsl:value-of select="TKhai/DLTKhai/TTChung/So"/>
					</div>
					<div>V/v Đăng ký tài khoản truy cập Cổng thông tin hóa đơn điện tử, chứng từ điện tử</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<i><xsl:value-of select="TKhai/DLTKhai/TTChung/DDanh"/>, ngày <xsl:value-of select="ihtkk:stringDatetime(TKhai/DLTKhai/TTChung/NLap,'dd')"/> 
					tháng <xsl:value-of select="ihtkk:stringDatetime(TKhai/DLTKhai/TTChung/NLap,'mm')"/>
					năm <xsl:value-of select="ihtkk:stringDatetime(TKhai/DLTKhai/TTChung/NLap,'yyyy')"/></i>
					</div>
				</td>
				<br/>
			</tr>
			<br/>
			<tr><br/></tr>
			<tr>
			<br/>
				<td colspan="2" align="center">
					Kính gửi: Tổng cục Thuế<br/>
				</td>
			</tr>
			<br/>
			<tr>
						<td/>
						<td class="align-l" colspan="2" style="width:100%; text-align:center;">
							<xsl:if test="TKhai/DLTKhai/TTChung/HThuc ='1'">
								[X]    Đăng ký mới
								<br/>[ ]     Thay đổi thông tin
								<br/>[ ]     Gia hạn
								<br/>[ ]     Chấm dứt
							</xsl:if>
							<xsl:if test="TKhai/DLTKhai/TTChung/HThuc ='2'">
								[ ]     Đăng ký mới
								<br/>[X]    Thay đổi thông tin
								<br/>[ ]     Gia hạn
								<br/>[ ]     Chấm dứt
							</xsl:if>
							<xsl:if test="TKhai/DLTKhai/TTChung/HThuc ='4'">
								[ ]     Đăng ký mới
								<br/>[ ]    Thay đổi thông tin
								<br/>[X]    Gia hạn
								<br/>[ ]     Chấm dứt
							</xsl:if>
							<xsl:if test="TKhai/DLTKhai/TTChung/HThuc ='3'">
								[ ]     Đăng ký mới
								<br/>[ ]     Thay đổi thông tin
								<br/>[ ]     Gia hạn
								<br/>[X]    Chấm dứt
							</xsl:if>
						</td>
					</tr>
		</tbody>
	</table>
</xsl:template>
 <xsl:template name="tkhaiFooter_01_CCCT_DK">

	<div class="footer_div">
		<table style="width:100%; float:right;">
			<tr>
				<td width="25%">
					<b/>
				</td>
				<td colspan="1" width="30%"/>
			</tr>
			<tr>
				<td width="25%"/>
				<td colspan="1" width="30%">
					<!-- <xsl:value-of select="$kskthue/TDLThue"/> -->
				</td>
				<td width="50%" class="align-c">
					<b>THỦ TRƯỞNG ĐƠN VỊ</b>
					<br/><i>(Ký tên và đóng dấu)</i>
				</td>
			</tr>
			<tr>
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				<td width="25%"/>
				<td width="30%"/>
				<td colspan="1" width="35%" class="align-c"/>
			</tr>
		</table>
	</div>
</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="ndtkhaihddt" select="TKhai/DLTKhai"/>
	<xsl:variable name="moTaBieuMau" select="''"/>
	<xsl:variable name="ghiChuPL" select="''"/>
	  <xsl:call-template name="tkhaiHeader_01_CCTT_DK_TT91">
		<xsl:with-param name="MSo" select="'01/CCTT-ĐK'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
				<br/>

				<div>          <b>1. Cơ quan đề nghị:</b></div>
				<div>          Tên cơ quan:  <xsl:value-of select="TKhai/DLTKhai/TTChung/TNNT"/></div>
				<div>          Địa chỉ: <xsl:value-of select="TKhai/DLTKhai/TTChung/DChi"/></div>
				<div>          Điện thoại: <xsl:value-of select="TKhai/DLTKhai/TTChung/SDTCQuan"/></div>
				<div>          Fax: <xsl:value-of select="TKhai/DLTKhai/TTChung/Fax"/></div>
				<br/>
				<div>          Đầu mối liên hệ:</div>
				<div>          Tên người liên hệ: <xsl:value-of select="TKhai/DLTKhai/TTChung/TNLHe"/></div>
				<div>          Điện thoại: <xsl:value-of select="TKhai/DLTKhai/TTChung/SDTNLHe"/></div>
				<div>          Thư điện tử: <xsl:value-of select="TKhai/DLTKhai/TTChung/DCTDTu"/></div>
				
				<div>          <b>2. Nội dung đề nghị:</b></div>
	
			<xsl:if test="TKhai/DLTKhai/TTChung/HThuc = '1'">
				<div>          a) Đề nghị đăng ký mới hoặc bổ sung nội dung cung cấp thông tin hóa đơn điện tử, chứng từ điện tử với các chỉ tiêu thông tin như sau:</div>
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Chỉ tiêu thông tin</b></td>
						   <td class="align-c"><b>Mục đích sử dụng</b></td>				   						   						   						   						   
						 </tr>
						<tr>	
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/CTieu/NDCTieu">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-c"><xsl:value-of select="CTTTin"/></td>
								  <td class="align-c"><xsl:value-of select="MDSDung"/></td>		
								 </tr>
							</xsl:for-each>
						</tr>
					</table>
				<div>          b) Cấp mới tài khoản truy cập Cổng thông tin hóa đơn điện tử, chứng từ điện tử theo danh sách sau:</div>
					<table class="tkhai_table">
						 <tr>
						   <td rowspan="2" class="align-c"><b>STT</b></td>
						   <td rowspan="2" class="align-c"><b>Họ và tên</b></td>
						   <td rowspan="2" class="align-c"><b>Đơn vị</b></td>
							<td rowspan="2" class="align-c"><b>Điện thoại di động</b></td>
						   <td rowspan="2" class="align-c"><b>Thư điện tử</b></td>
						   <td rowspan="2" class="align-c"><b>Mục đích sử dụng</b></td>	
							<td colspan="2" class="align-c"><b>Thời hạn sử dụng (tháng)</b></td>							   
						 </tr>
						 <tr>
							<td>Từ ngày</td>
							<td>Đến ngày</td>
						 </tr>
						<tr>	
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/CMoi/NDCMoi">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-c"><xsl:value-of select="Ten"/></td>
								  <td class="align-c"><xsl:value-of select="Dvi"/></td>
								  <td class="align-c"><xsl:value-of select="SDThoai"/></td>	
									<td class="align-c"><xsl:value-of select="DCTDTu"/></td>
								  <td class="align-c"><xsl:value-of select="MDSDung"/></td>	
									<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(DNgay,'dd/mm/yyyy')"/></td>							  
								 </tr>
							</xsl:for-each>
						</tr>
					</table>
			</xsl:if>
			<xsl:if test="TKhai/DLTKhai/TTChung/HThuc = '2'">
				<div>          c) Bổ sung thời hạn sử dụng tài khoản truy cập Cổng thông tin hóa đơn điện tử, chứng từ điện tử theo danh sách sau:</div>
				<table class="tkhai_table">
						 <tr>
						   <td rowspan="2" class="align-c"><b>STT</b></td>
						   <td rowspan="2" class="align-c"><b>Họ và tên</b></td>
						   <td rowspan="2" class="align-c"><b>Đơn vị</b></td>
							<td rowspan="2" class="align-c"><b>Điện thoại di động</b></td>
						   <td rowspan="2" class="align-c"><b>Thư điện tử</b></td>
						   <td rowspan="2" class="align-c"><b>Tên tài khoản</b></td>	
							<td colspan="2" class="align-c"><b>Thời hạn sử dụng (tháng)</b></td>							   
						 </tr>
						 <tr>
							<td>Từ ngày</td>
							<td>Đến ngày</td>
						 </tr>
						<tr>	
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/BSung/NDBSung">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-c"><xsl:value-of select="Ten"/></td>
								  <td class="align-c"><xsl:value-of select="Dvi"/></td>
								  <td class="align-c"><xsl:value-of select="SDThoai"/></td>	
									<td class="align-c"><xsl:value-of select="DCTDTu"/></td>
								  <td class="align-c"><xsl:value-of select="TTKhoan"/></td>	
									<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(TNgay,'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(DNgay,'dd/mm/yyyy')"/></td>							  
								 </tr>
							</xsl:for-each>
						</tr>
					</table>
			</xsl:if>
			<xsl:if test="TKhai/DLTKhai/TTChung/HThuc = '3'">
				<div>          d) Chấm dứt sử dụng tài khoản truy cập Cổng thông tin hóa đơn điện tử, chứng từ điện tử theo danh sách sau:</div>
				<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Họ và tên</b></td>
						   <td class="align-c"><b>Đơn vị</b></td>
						   <td class="align-c"><b>Điện thoại di động</b></td>
						   <td class="align-c"><b>Thư điện tử</b></td>
						   <td class="align-c"><b>Tên tài khoản</b></td>	
							<td class="align-c"><b>Lý do thu hồi</b></td>							   
						 </tr>
						<tr>	
							<xsl:for-each select="TKhai/DLTKhai/NDTKhai/CDut/NDCDut">
									<xsl:variable name="currentRows1" select="position()"/>
								<tr>
								  <td class="align-c"><xsl:value-of select="$currentRows1"/></td>
								  <td class="align-c"><xsl:value-of select="Ten"/></td>
								  <td class="align-c"><xsl:value-of select="Dvi"/></td>
								  <td class="align-c"><xsl:value-of select="SDThoai"/></td>	
									<td class="align-c"><xsl:value-of select="DCTDTu"/></td>
								  <td class="align-c"><xsl:value-of select="TTKhoan"/></td>	
									<td class="align-c"><xsl:value-of select="LDTHoi"/></td>							  
								 </tr>
							</xsl:for-each>
						</tr>
					</table>
			</xsl:if>
				<div>          <b>3. Hình thức nhận văn bản trả lời: </b></div>
				<div>          [ ]     Nhận văn bản giấy</div>
				<div>          [X]    Nhận văn bản điện tử tại địa chỉ thư điện tử</div>
				<br/>
				<div>          Chúng tôi cam kết truy cập Hệ thống dữ liệu hóa đơn điện tử của cơ quan Thuế đảm bảo bí mật nhà nước, bí mật thông tin của người nộp thuế theo quy định của pháp luật; thực hiện theo các hướng dẫn, thông báo của cơ quan thuế và phối hợp khi có yêu cầu của cơ quan thuế gửi đến địa chỉ thư điện tử chúng tôi đã đăng ký nêu trên theo quy định của pháp luật.</div>
				<div>          Chúng tôi cam kết hoàn toàn chịu trách nhiệm quản lý và sử dụng tài khoản theo các quy định của cơ quan thuế và pháp luật về thuế.</div>
				<div>          Trân trọng./.</div>		
			</div>	
		</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter_01_CCCT_DK"/>
<div id="sigDiv"/>
</td>
</tr>
</table>		
 	</xsl:template>		
</xsl:stylesheet>
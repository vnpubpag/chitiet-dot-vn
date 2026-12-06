<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_20DK_TCT_105">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="align-c"><b>TỜ KHAI ĐĂNG KÝ THUẾ </b> 
					<br/><i>(Dùng cho người phụ thuộc của cá nhân có thu nhập từ tiền lương, tiền công) </i>
					</td>
				</tr>
				
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
				     <td class="align-c">Đăng ký thuế: [<xsl:if test="$tkchinh/dangKyThue = 'true' or $tkchinh/dangKyThue = '1'">x</xsl:if>]                    
				     Thay đổi thông tin đăng ký thuế: [<xsl:if test="$tkchinh/thayDoiTTin = 'true' or $tkchinh/thayDoiTTin = '1'">x</xsl:if>] </td>
			</tr>
							
			</table>
			<br/>
						
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">1. Họ và tên cá nhân có thu nhập: <xsl:value-of select="$ttkthue/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">2. Mã số thuế: <xsl:value-of select="$ttkthue/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">3. Địa chỉ cá nhân nhận thông báo mã số NPT: <xsl:value-of select="$tkchinh/diaChiNhanTB"/>
					</td>
				</tr>
				<tr>
					<td>4. Nơi đăng ký giảm trừ người phụ thuộc (tổ chức, cá nhân trả thu nhập/cơ quan quản lý): <xsl:value-of select="$tkchinh/NoiDangKyGiamTru/ten_CQT"/>
					</td>
				</tr>
				<tr>
					<td>5. Mã số thuế của tổ chức, cá nhân trả thu nhập (nếu có): <xsl:value-of select="$tkchinh/mst_ToChucCaNhan"/>
					</td>
				</tr>
				<tr>
					<td>6. Thông tin về người phụ thuộc và thông tin đăng ký giảm trừ gia cảnh như sau:
					</td>
				</tr>
			</table>
		</div>
		
	</xsl:template>
 <xsl:template name="tkhaiFooter_20DK_TCT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:if test="$ttkthue/nhanKQQuaBuuDien = 'true'">
					<input type="checkbox" checked="true" disabled="disabled"/>
				</xsl:if>
				<xsl:if test="$ttkthue/nhanKQQuaBuuDien != 'true'">
					<input type="checkbox" disabled="disabled"/>
				</xsl:if>
				<b> Không nhận kết quả tại trụ sở cơ quan thuế</b>
	<br/><span><i>(MST: Mã số thuế; CMND: Chứng minh nhân dân; CCCD: Căn cước công dân)</i> </span>			
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./.</span>
	
	<div class="footer_div">
		
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					<br/> <br/>
					
				</td>
				<td colspan="1" width="30%">
					
					 <br/> <br/>
					
				</td>
					<td width="35%" class="align-c">
					<b>CÁ NHÂN CÓ THU NHẬP</b>
					<br/>
					<i>(Ký và ghi rõ họ tên)</i>
					</td>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 105/TT-BTC ngày 03/12/2020 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_20DK_TCT_105">
		<xsl:with-param name="mauTKhai" select="'20-ĐK-TCT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
            <div class="content">
            <xsl:if test="$tkchinh/dangKyThue='true' or $tkchinh/dangKyThue='1'">
          		<td><b>I. Người phụ thuộc đăng ký thuế bằng CMND/CCCD/Hộ chiếu:</b></td>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Họ và tên người phụ thuộc</b></td>
						<td class="align-c"><b>Ngày sinh</b></td>
						<td class="align-c"><b>Quốc tịch</b></td>
						<td class="align-c"><b>Sống ở nước ngoài</b></td>
						<td class="align-c"><b>Loại giấy tờ tùy thân của cá nhân (CMND/CCCD/Hộ chiếu)</b></td>
						<td class="align-c"><b>Số</b></td>
						<td class="align-c"><b>Ngày cấp</b></td>
						<td class="align-c"><b>Nơi cấp</b></td>
						<td class="align-c" colspan="4"><b>Địa chỉ nơi thường trú</b></td>
						<td class="align-c" colspan="4"><b>Địa chỉ hiện tại</b></td>
						<td class="align-c"><b>Quan hệ với người nộp thuế</b></td>
					</tr>
					<!--<tr>
						<td class="align-c"><b>Số nhà/ đường phố</b></td>
						<td class="align-c"><b>Xã, phường</b></td>
						<td class="align-c"><b>Quận, huyện</b></td>
						<td class="align-c"><b>Tỉnh, thành</b></td>
						<td class="align-c"><b>Số nhà/ đường phố</b></td>
						<td class="align-c"><b>Xã, phường</b></td>
						<td class="align-c"><b>Quận, huyện</b></td>
						<td class="align-c"><b>Tỉnh, thành phố</b></td>
					</tr>-->
					<tr>
							   <td class="align-c">(1)</td>
							   <td class="align-c">(2)</td>
							   <td class="align-c">(3)</td>
							   <td class="align-c">(5)</td>
							   <td class="align-c"/>
							   <td class="align-c">(6)</td>
							   <td class="align-c">(7)</td>
							   <td class="align-c">(8)</td>
							   <td class="align-c">(9)</td>
							   <td class="align-c" colspan="4">(10)</td>
							   <td class="align-c" colspan="4">(11)</td>
							   <td class="align-c">(12)</td>
							   <!--<td class="align-c">(13)</td>
							   <td class="align-c">(14)</td>
							   <td class="align-c">(15)</td>
							   <td class="align-c">(16)</td>
							   <td class="align-c">(17)</td>
							   <td class="align-c">(18)</td>-->
					</tr>
					<xsl:for-each select="$tkchinh/DSachNPTDaCoMST">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct2"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct3,'dd/mm/yyyy')"/></td>
							 <td class="align-c"><xsl:value-of select="ct5"/></td>
							 <td class="align-c">
							      <xsl:if test="songNuocNgoai = 'true'"> [x]</xsl:if>
							      <xsl:if test="songNuocNgoai = 'false'">[]</xsl:if>			
							      <xsl:if test="songNuocNgoai = '1'"> [x]</xsl:if>
							      <xsl:if test="songNuocNgoai = '0'">[]</xsl:if>				
							 </td>
							 <td class="align-c"><xsl:value-of select="CT6/ct6_ten"/></td>
							 <td class="align-c"><xsl:value-of select="CT6/ct6_soGiayTo"/></td>
							 <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(CT6/ct6_ngayCap,'dd/mm/yyyy')"/></td>
							 <td class="align-l"><xsl:value-of select="CT6/ct6_noiCap_ten"/></td>
							 <td class="align-c" colspan="4">
							<lable><xsl:value-of select="DCThuongTru/ct21"/>, <xsl:value-of select="DCThuongTru/ct24"/>, <xsl:value-of select="DCThuongTru/ct23"/>, <xsl:value-of select="DCThuongTru/ct22"/></lable>
							 </td>
							<td class="align-c" colspan="4">
							<xsl:value-of select="DCHienTai/ct25"/>, <xsl:value-of select="DCHienTai/ct28"/>, <xsl:value-of select="DCHienTai/ct27"/>, <xsl:value-of select="DCHienTai/ct26"/> 
							</td>
							 <!--<td class="align-l"><xsl:value-of select="DCThuongTru/ct21"/></td>
							 <td class="align-l"><xsl:value-of select="DCThuongTru/ct24"/></td>
							 <td class="align-l"><xsl:value-of select="DCThuongTru/ct23"/></td>
							 <td class="align-l"><xsl:value-of select="DCThuongTru/ct22"/></td>
							 <td class="align-l"><xsl:value-of select="DCHienTai/ct25"/></td>
							 <td class="align-l"><xsl:value-of select="DCHienTai/ct28"/></td>
							 <td class="align-l"><xsl:value-of select="DCHienTai/ct27"/></td>
							 <td class="align-l"><xsl:value-of select="DCHienTai/ct26"/></td>-->
							 <td class="align-l"><xsl:value-of select="ct7"/></td>
							</tr>
					</xsl:for-each>
						</table>
				<br/>
					<td><b>II. Người phụ thuộc đăng ký thuế bằng giấy khai sinh:</b></td>
				<br/>
					<table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="3"><b>STT</b></td>
						<td class="align-c" rowspan="3"><b>Họ và tên</b></td>
						<td class="align-c" colspan="7"><b>Thông tin trên giấy khai sinh</b></td>
						
						<td class="align-c" rowspan="3"><b>Quốc tịch</b></td>
						<td class="align-c" rowspan="3"><b>Quan hệ với người nộp thuế</b></td>
						</tr>
					<tr>
						<td class="align-c" rowspan="2"><b>Ngày sinh</b></td>
						<td class="align-c" rowspan="2"><b>Số</b></td>
						<td class="align-c" rowspan="2"><b>Ngày cấp</b></td>
						<td class="align-c" colspan="4"><b>Nơi đăng ký</b></td>
						
					</tr>
					<tr>
						<td class="align-c"><b>Quốc gia</b></td>
						<td class="align-c"><b>Tỉnh, thành phố</b></td>
						<td class="align-c"><b>Quận, huyện</b></td>
						<td class="align-c"><b>Xã, phường</b></td>
					</tr>
					<tr>
								<td class="align-c">(13)</td>
							   <td class="align-c">(14)</td>
							   <td class="align-c">(16)</td>
							   <td class="align-c">(17)</td>
							   <td class="align-c">(18)</td>
							   <td class="align-c">(19)</td>
							   <td class="align-c">(20)</td>
							   <td class="align-c">(21)</td>
							   <td class="align-c">(22)</td>
							   <td class="align-c">(23)</td>
							   <td class="align-c">(24)</td>
							   
					</tr>
			<xsl:for-each select="$tkchinh/DSachNPTChuaCoMST">
							<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct11"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct12,'dd/mm/yyyy')"/></td>
							 <td class="align-c"><xsl:value-of select="ct13"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct14,'dd/mm/yyyy')"/></td>
							 <td class="align-c"><xsl:value-of select="ct15"/></td>
							 <td class="align-l"><xsl:value-of select="ct16"/></td>
							 
							 <td class="align-l"><xsl:value-of select="ct17"/></td>
							 <td class="align-l"><xsl:value-of select="ct18"/></td>
							 <td class="align-l"><xsl:value-of select="ct19"/></td>
							 <td class="align-l"><xsl:value-of select="ct20"/></td>
						</tr>
							</xsl:for-each>
						</table>
				  </xsl:if>
				  
				  <xsl:if test="$tkchinh/thayDoiTTin='true' or $tkchinh/thayDoiTTin='1'">
          	<td><b>I. Người phụ thuộc đăng ký thuế bằng CMND/CCCD/Hộ chiếu:</b></td>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Họ và tên người phụ thuộc</b></td>
						<td class="align-c"><b>Ngày sinh</b></td>
						<td class="align-c"><b>MST (nếu có)</b></td>
						<td class="align-c"><b>Quốc tịch</b></td>
						<td class="align-c"><b>Sống ở nước ngoài</b></td>
						<td class="align-c"><b>CMND kê khai sai</b></td>
						<td class="align-c"><b>Loại giấy tờ tùy thân của cá nhân (CMND/CCCD/Hộ chiếu)</b></td>
						<td class="align-c"><b>Số</b></td>
						<td class="align-c"><b>Ngày cấp</b></td>
						<td class="align-c"><b>Nơi cấp</b></td>
						<td class="align-c" colspan="4"><b>Địa chỉ nơi thường trú</b></td>
						<td class="align-c" colspan="4"><b>Địa chỉ hiện tại</b></td>
						<td class="align-c"><b>Quan hệ với người nộp thuế</b></td>
					</tr>
					<!--<tr>
						<td class="align-c"><b>Số nhà/ đường phố</b></td>
						<td class="align-c"><b>Xã, phường</b></td>
						<td class="align-c"><b>Quận, huyện</b></td>
						<td class="align-c"><b>Tỉnh, thành phố</b></td>
						<td class="align-c"><b>Số nhà/ đường phố</b></td>
						<td class="align-c"><b>Xã, phường</b></td>
						<td class="align-c"><b>Quận, huyện</b></td>
						<td class="align-c"><b>Tỉnh, thành phố</b></td>
					</tr>-->
					<tr>
							   <td class="align-c">(1)</td>
							   <td class="align-c">(2)</td>
							   <td class="align-c">(3)</td>
							   <td class="align-c">(4)</td>
							   <td class="align-c">(5)</td>
							   <td class="align-c"/>
							   <td class="align-c"/>
							    <td class="align-c">(6)</td>
							   <td class="align-c">(7)</td>
							   <td class="align-c">(8)</td>
							   <td class="align-c">(9)</td>
							   <td class="align-c" colspan="4">(10)</td>
							   <td class="align-c" colspan="4">(11)</td>
							   <td class="align-c">(12)</td>
							 <!--  <td class="align-c">(13)</td>
							   <td class="align-c">(14)</td>
							   <td class="align-c">(15)</td>
							   <td class="align-c">(16)</td>
							   <td class="align-c">(17)</td>
							   <td class="align-c">(18)</td>
							   <td class="align-c">(19)</td>
							   <td class="align-c">(20)</td>-->
					</tr>
                    <xsl:for-each select="$tkchinh/DSachNPTDaCoMST">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-c"><xsl:value-of select="ct2"/></td>
							  <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct3,'dd/mm/yyyy')"/></td>
							 <td class="align-l"><xsl:value-of select="ct4"/></td>
							 <td class="align-c"><xsl:value-of select="ct5"/></td>
							 <td class="align-c">
							      <xsl:if test="songNuocNgoai = 'true'"> [x]</xsl:if>
							      <xsl:if test="songNuocNgoai = 'false'">[]</xsl:if>			
							      <xsl:if test="songNuocNgoai = '1'"> [x]</xsl:if>
							      <xsl:if test="songNuocNgoai = '0'">[]</xsl:if>				
							 </td>
							 <td class="align-c">
							      <xsl:if test="cmndKeKhaiSai = 'true'"> [x]</xsl:if>
							      <xsl:if test="cmndKeKhaiSai = 'false'">[]</xsl:if>			
							      <xsl:if test="cmndKeKhaiSai = '1'"> [x]</xsl:if>
							      <xsl:if test="cmndKeKhaiSai = '0'">[]</xsl:if>				
							 </td>
							 <td class="align-c"><xsl:value-of select="CT6/ct6_ten"/></td>
							 <td class="align-c"><xsl:value-of select="CT6/ct6_soGiayTo"/></td>
							 <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(CT6/ct6_ngayCap,'dd/mm/yyyy')"/></td>
							 <td class="align-l"><xsl:value-of select="CT6/ct6_noiCap_ten"/></td>
							 <td class="align-c" colspan="4">
							<lable><xsl:value-of select="DCThuongTru/ct21"/>, <xsl:value-of select="DCThuongTru/ct24"/>, <xsl:value-of select="DCThuongTru/ct23"/>, <xsl:value-of select="DCThuongTru/ct22"/>
							</lable>
							 </td>
							<td class="align-c" colspan="4">
							<xsl:value-of select="DCHienTai/ct25"/>, <xsl:value-of select="DCHienTai/ct28"/>, <xsl:value-of select="DCHienTai/ct27"/>, <xsl:value-of select="DCHienTai/ct26"/> 
							</td>
							 <!--<td class="align-l"><xsl:value-of select="DCThuongTru/ct21"/></td>
							 <td class="align-l"><xsl:value-of select="DCThuongTru/ct24"/></td>
							 <td class="align-l"><xsl:value-of select="DCThuongTru/ct23"/></td>
							 <td class="align-l"><xsl:value-of select="DCThuongTru/ct22"/></td>
							 <td class="align-l"><xsl:value-of select="DCHienTai/ct25"/></td>
							 <td class="align-l"><xsl:value-of select="DCHienTai/ct28"/></td>
							 <td class="align-l"><xsl:value-of select="DCHienTai/ct27"/></td>
							 <td class="align-l"><xsl:value-of select="DCHienTai/ct26"/></td>-->
							 <td class="align-l"><xsl:value-of select="ct7"/></td>
							</tr>
		
							</xsl:for-each>
							</table>
							<br/>
							<td><b>II. Người phụ thuộc đăng ký thuế bằng giấy khai sinh:  </b></td>
				<table class="tkhai_table">
				<tr>
						<td class="align-c" rowspan="3"><b>STT</b></td>
						<td class="align-c" rowspan="3"><b>Họ và tên</b></td>
						<td class="align-c" rowspan="3"><b>MST (nếu có)</b></td>
						<td class="align-c" colspan="7"><b>Thông tin trên giấy khai sinh</b></td>
						<td class="align-c" rowspan="3"><b>Quốc tịch</b></td>
						<td class="align-c" rowspan="3"><b>Quan hệ với người nộp thuế</b></td>
						</tr>
					<tr>
						<td class="align-c" rowspan="2"><b>Ngày sinh</b></td>
						<td class="align-c" rowspan="2"><b>Số</b></td>
						<td class="align-c" rowspan="2"><b>Ngày cấp</b></td>
						<td class="align-c" colspan="4"><b>Nơi đăng ký</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>Quốc gia</b></td>
						<td class="align-c"><b>Tỉnh, thành phố</b></td>
						<td class="align-c"><b>Quận, huyện</b></td>
						<td class="align-c"><b>Xã, phường</b></td>
					</tr>
					<tr>
							   
							   <td class="align-c">(13)</td>
							   <td class="align-c">(14)</td>
							   <td class="align-c">(15)</td>
							   <td class="align-c">(16)</td>
							   <td class="align-c">(17)</td>
							   <td class="align-c">(18)</td>
							   <td class="align-c">(19)</td>
							   <td class="align-c">(20)</td>
							   <td class="align-c">(21)</td>
							   <td class="align-c">(22)</td>
							   <td class="align-c">(23)</td>
							   <td class="align-c">(24)</td>
							   
					</tr>
							<xsl:for-each select="$tkchinh/DSachNPTChuaCoMST">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct11"/></td>
							 <td class="align-l"><xsl:value-of select="mst"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct12,'dd/mm/yyyy')"/></td>
							 <td class="align-c"><xsl:value-of select="ct13"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct16,'dd/mm/yyyy')"/></td>
							 <td class="align-c"><xsl:value-of select="ct14"/></td>
							 <td class="align-l"><xsl:value-of select="ct15"/></td>
							 
							 <td class="align-l"><xsl:value-of select="ct16"/></td>
							 <td class="align-l"><xsl:value-of select="ct17"/></td>
							 <td class="align-l"><xsl:value-of select="ct18"/></td>
							 <td class="align-l"><xsl:value-of select="ct19"/></td>
							 <td class="align-l"><xsl:value-of select="ct20"/></td>
							</tr>
							</xsl:for-each>
			
						</table>
				  </xsl:if>
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter_20DK_TCT"/>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>	
	</div>
		</div>
		
		
	</xsl:template>		
</xsl:stylesheet>
<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_dangkythue_HKD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td style="width:73%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM
							<br/>Độc lập - Tự do - Hạnh phúc
						</b>
						<br/>---------------------------
						<br/>
					</td>
					<td style="width:23% ; vertical-align: top;" rowSpan="4" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số:<b>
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
					<td class="align-c"><b>THÔNG BÁO<br/>
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/dangKyMoi='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/dangKyMoi='1'">
					Về việc thành lập đối với địa điểm kinh doanh
					</xsl:if>
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/thayDoiThongTin='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/thayDoiThongTin='1'">
					Về việc thay đổi thông tin đối với địa điểm kinh doanh
					</xsl:if>
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tamNgung='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tamNgung='1'">
					Về việc tạm ngừng đối với địa điểm kinh doanh
					</xsl:if>
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/khoiPhucTamNgung='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/khoiPhucTamNgung='1'">
					Về việc khôi phục tạm ngừng kinh doanh trước thời hạn đối với địa điểm kinh doanh
					</xsl:if>
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/chamDutHoatDong='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/chamDutHoatDong='1'">
					Về việc khôi phục tạm ngừng đối với địa điểm kinh doanh
					</xsl:if>
					</b> 
					<br/>
					<br/>
					</td>
					</tr>
				
				<tr>
				<td class="align-c">
				Kính gửi: <xsl:value-of select="$ttkthue/tenCQTQuanLy"/>
				</td>
				</tr>
			</table>
			<br/>
				<table class="ttinnnt_table">
				<tr>
					<td colspan="3"><b>1. Người nộp thuế: </b> <xsl:value-of select="$ttkthue/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3"><b>2. Mã số thuế: </b><xsl:value-of select="$ttkthue/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3"><b>3. Thông tin đại lý thuế (nếu có): </b>
					</td>
				</tr>
				<tr>
					<td colspan="3">3a. Tên: <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">3b. Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
					</td>
				</tr>
				<tr>
				<td colspan="3">Thông báo về việc 
				<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/dangKyMoi='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/dangKyMoi='1'">
					thành lập địa điểm kinh doanh như sau:
					</xsl:if>
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/thayDoiThongTin='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/thayDoiThongTin='1'">
					thay đổi thông tin địa điểm kinh doanh như sau:
					</xsl:if>
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tamNgung='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tamNgung='1'">
					tạm ngừng địa điểm kinh doanh như sau:
					</xsl:if>
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/khoiPhucTamNgung='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/khoiPhucTamNgung='1'">
					khôi phục tạm ngừng kinh doanh trước thời hạn địa điểm kinh doanh như sau:
					</xsl:if>
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/chamDutHoatDong='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/chamDutHoatDong='1'">
					chấm dứt địa điểm kinh doanh như sau:
					</xsl:if>
				
					</td>
				</tr>
				
				
				
				
				
			</table>
			
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_DKT_HKD">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam kết những nội dung kê khai là đúng và chịu trách nhiệm trước pháp luật về những nội dung đã khai./. </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i>(Ký và ghi rõ họ tên/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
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
		
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 18/2026/TT-BTC ngày 05/3/2026 của Bộ trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_dangkythue_HKD">
		<xsl:with-param name="mauTKhai" select="'01/TB-ĐĐKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		
	  </xsl:call-template>
 	<div class="ndungtkhai_div">
            <div class="content"> 

					
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/dangKyMoi='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/dangKyMoi='1'">
						
							<br/>
										
		<table class="tkhai_table">
							  <tr>
								
								<td class="align-c" rowspan="1"><b>Tên địa điểm kinh doanh</b></td>
								
								<td class="align-c" rowspan="1"><b>Hình thức kinh doanh thương mại điện tử</b></td>
								<td class="align-c" rowspan="1"><b>Ngày bắt đầu hoạt động</b></td>
								<td class="align-c" rowspan="1"><b>Ngành nghề kinh doanh chính</b></td>
								
								<td class="align-c" rowspan="1"><b>Số nhà, đường phố (thôn/ xóm)</b></td>
								<td class="align-c" rowspan="1"><b>Xã/Phường/Đặc khu</b></td>
								<td class="align-c" rowspan="1"><b>Tỉnh/ thành phố</b></td>
								<td class="align-c" rowspan="1"><b>Mã định danh địa điểm (nếu có)</b></td>
								<td class="align-c" rowspan="1"><b>Mã trang trại (nếu có đối với trường hợp hoạt động theo mô hình kinh tế trang trại)</b></td>
								
							  </tr>
							  <tr>
							<td class="align-c">(1)</td>
							
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)</td>
							<td class="align-c">(8)</td>
							<td class="align-c">(9)</td>
							
						</tr>
						<xsl:for-each select="$tkchinh/DangKyCapMoi/ChiTietThuTucDangKyMoi">
												<xsl:variable name="currentRows" select="position()"/>
								<tr>
								
								
								<td class="align-c"> <xsl:value-of select="tenDiaDiemKD"/></td>
								
								<td class="align-c"><xsl:if test="hinhThuc_KD_TMDT='true' or hinhThuc_KD_TMDT='1'">x</xsl:if></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayHoatDong,'dd/mm/yyyy')"/></td>
								
								<td class="align-c"> <xsl:value-of select="tenNganhNghe"/></td>
								
								<td class="align-c"> <xsl:value-of select="soNha"/></td>	
								<td class="align-c"> <xsl:value-of select="ten_XaPhuong"/></td>	
								
								<td class="align-c"> <xsl:value-of select="tenTinh"/></td>	
								
								<td class="align-c"> <xsl:value-of select="maDinhDanhDiaDiem"/></td>
								<td class="align-c"> <xsl:value-of select="maTrangTrai"/></td>
								
									
								</tr>
								</xsl:for-each>
							   
		
                 </table>
					</xsl:if>
		</div>	

 <div class="content"> 

					
					<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/thayDoiThongTin='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/thayDoiThongTin='1'">
						
							<br/>
										
		<table class="tkhai_table">
							  <tr>
								<td class="align-c" rowspan="1"><b>Mã địa điểm kinh doanh</b></td>
								<td class="align-c" rowspan="1"><b>Tên địa điểm kinh doanh</b></td>
								<td class="align-c" rowspan="1"><b>Chuyển thành trụ sở chính (tích “x”)</b></td>
								<td class="align-c" rowspan="1"><b>Ngày bắt đầu hoạt động</b></td>
								<td class="align-c" rowspan="1"><b>Ngành nghề kinh doanh chính</b></td>
								
								<td class="align-c" rowspan="1"><b>Số nhà, đường phố (thôn/ xóm)</b></td>
								<td class="align-c" rowspan="1"><b>Xã/Phường/Đặc khu</b></td>
								<td class="align-c" rowspan="1"><b>Tỉnh/ thành phố</b></td>
								<td class="align-c" rowspan="1"><b>Mã định danh địa điểm (nếu có)</b></td>
								<td class="align-c" rowspan="1"><b>Mã trang trại (nếu có đối với trường hợp hoạt động theo mô hình kinh tế trang trại)</b></td>
								
							  </tr>
							  <tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							<td class="align-c">(7)</td>
							<td class="align-c">(8)</td>
							<td class="align-c">(9)</td>
							<td class="align-c">(10)</td>
							
						</tr>
						<xsl:for-each select="$tkchinh/ThayDoiTTin/ChiTietThayDoiThongTin">
												<xsl:variable name="currentRows" select="position()"/>
								<tr>
								
								<td class="align-c"> <xsl:value-of select="maDiaDiemKD"/></td>
								<td class="align-c"> <xsl:value-of select="tenDiaDiemKD"/></td>
								<td class="align-c"><xsl:if test="diaDiemKDChinh='true' or diaDiemKDChinh='1'">x</xsl:if></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayHoatDong,'dd/mm/yyyy')"/></td>
								
								<td class="align-c"> <xsl:value-of select="tenNganhNghe"/></td>
								
								<td class="align-c"> <xsl:value-of select="soNha"/></td>	
								<td class="align-c"> <xsl:value-of select="ten_XaPhuong"/></td>	
								
								<td class="align-c"> <xsl:value-of select="tenTinh"/></td>	
								
								<td class="align-c"> <xsl:value-of select="maDinhDanhDiaDiem"/></td>
								<td class="align-c"> <xsl:value-of select="maTrangTrai"/></td>
								
									
								</tr>
								</xsl:for-each>
							   
		
                 </table>
					</xsl:if>
		</div>	




		
<div class="content"> 
<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tamNgung='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/tamNgung='1'">
<br/>
		
		<table class="tkhai_table">
							  <tr>
								<td class="align-c" rowspan="2"><b>Mã địa điểm kinh doanh</b></td>
								<td class="align-c" rowspan="2"><b>Tên địa điểm kinh doanh</b></td>
								<td class="align-c" colspan="3"><b>Thông tin tạm ngừng kinh doanh</b></td>
								
								
							  </tr>
							  	
			            <tr>
						
				            <td class="align-c"><b>Từ ngày tháng năm</b></td>
				            <td class="align-c"><b>Đến ngày tháng năm</b></td>
				            <td class="align-c"><b>Lý do tạm ngừng</b></td>
						
				            							
							 </tr>
							  <tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							
							
						</tr>
						<xsl:for-each select="$tkchinh/TamNgungKinhDoanh/ChiTietTamNgungKinhDoanh">
												<xsl:variable name="currentRows" select="position()"/>
								<tr>
								
								<td class="align-c"> <xsl:value-of select="maDiaDiemKD"/></td>
								<td class="align-c"> <xsl:value-of select="tenDiaDiemKD"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tuNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(denNgay,'dd/mm/yyyy')"/></td>
								<td class="align-c"> <xsl:value-of select="lyDoTamNgung"/></td>
								
								</tr>
								</xsl:for-each>
							   
		
</table>
</xsl:if>
</div>
<div class="content"> 
<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/khoiPhucTamNgung='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/khoiPhucTamNgung='1'">
<br/>
		
		<table class="tkhai_table">
							  <tr>
								<td class="align-c" rowspan="2"><b>Mã địa điểm kinh doanh</b></td>
								<td class="align-c" rowspan="2"><b>Tên địa điểm kinh doanh</b></td>
								<td class="align-c" colspan="2"><b>Thời gian đã thông báo tạm ngừng kinh doanh</b></td>
								<td class="align-c" colspan="2"><b>Tiếp tục kinh doanh trước thời hạn đã thông báo kể từ ngày</b></td>
								
								
							  </tr>
							  	
			            <tr>
						
				            <td class="align-c"><b>Từ ngày tháng năm</b></td>
				            <td class="align-c"><b>Đến ngày tháng năm</b></td>
							<td class="align-c"><b>Ngày tháng năm</b></td>
				            <td class="align-c"><b>Lý do tiếp tục kinh doanh</b></td>
						
				            							
							 </tr>
							  <tr>
							<td class="align-c">(1)</td>
							<td class="align-c">(2)</td>
							<td class="align-c">(3)</td>
							<td class="align-c">(4)</td>
							<td class="align-c">(5)</td>
							<td class="align-c">(6)</td>
							
						</tr>
						<xsl:for-each select="$tkchinh/KhoiPhucTamNgungKD/ChiTietKhoiPhucTamNgung">
												<xsl:variable name="currentRows" select="position()"/>
								<tr>
								
								<td class="align-c"> <xsl:value-of select="maDiaDiemKD"/></td>
								<td class="align-c"> <xsl:value-of select="tenDiaDiemKD"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tuNgayTBTamNgung,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(denNgayTBTamNgung,'dd/mm/yyyy')"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayTiepTucKD,'dd/mm/yyyy')"/></td>
								
								<td class="align-c"> <xsl:value-of select="lyDoTiepTucKD"/></td>
								
								</tr>
								</xsl:for-each>
							   
		
</table>
</xsl:if>
</div>
<div class="content"> 
<xsl:if test="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/chamDutHoatDong='true' or HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/chamDutHoatDong='1'">
<br/>
			
		<table class="tkhai_table">
							  <tr>
								<td class="align-c" rowspan="1"><b>Mã địa điểm kinh doanh</b></td>
								<td class="align-c" rowspan="1"><b>Tên địa điểm kinh doanh</b></td>
								<td class="align-c" rowspan="1"><b>Ngày tháng năm chấm dứt hoạt động</b></td>
								<td class="align-c" rowspan="1"><b>Lý do chấm dứt hoạt động</b></td>
								
								
							  </tr>
							  
						<xsl:for-each select="$tkchinh/ChamDutHoatDongKD/ChiTietChamDutHoatDong">
												<xsl:variable name="currentRows" select="position()"/>
								<tr>
								
								<td class="align-c"> <xsl:value-of select="maDiaDiemKD"/></td>
								<td class="align-c"> <xsl:value-of select="tenDiaDiemKD"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayChamDutHoatDong,'dd/mm/yyyy')"/></td>
								<td class="align-c"> <xsl:value-of select="ten_LyDoChamDut"/></td>
								</tr>
								</xsl:for-each>
							   
		
</table>
</xsl:if>
</div>	
  </div>

	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter_DKT_HKD">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table> 

</xsl:template>		
</xsl:stylesheet>
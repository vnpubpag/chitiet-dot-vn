<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucTT01_4_HT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<!-- mới -->
				<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b/>
					</td>
					<td style="width:17% vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>(<i>
									<xsl:value-of select="$moTaBieuMau"/>
								</i>)
                    </div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				
				<tr>
					<td class="align-c" colspan="3">
						<i>
							Kèm theo Giấy đề nghị hoàn trả khoản thu NSNN số <xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/Header/so"/>, ngày <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/ngayKy,'yyyy')"/>
						</i>
					</td>
				</tr>
				<!-- end -->
				<tr>
					<td class="align-c" colspan="3">
						
							<b>[01] Kỳ hoàn thuế: từ ngày  <xsl:value-of select="ihtkk:stringDatetime (HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NoiDungDNHT/TTinDNHT/CTietTTinDNHT/ct3_TuKy_kyKKhaiTuNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime (HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NoiDungDNHT/TTinDNHT/CTietTTinDNHT/ct3_TuKy_kyKKhaiTuNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime (HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NoiDungDNHT/TTinDNHT/CTietTTinDNHT/ct3_TuKy_kyKKhaiTuNgay,'yyyy')"/>đến ngày  <xsl:value-of select="ihtkk:stringDatetime (HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NoiDungDNHT/TTinDNHT/CTietTTinDNHT/ct3_TuKy_kyKKhaiDenNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime (HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NoiDungDNHT/TTinDNHT/CTietTTinDNHT/ct3_TuKy_kyKKhaiDenNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime (HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/NoiDungDNHT/TTinDNHT/CTietTTinDNHT/ct3_TuKy_kyKKhaiDenNgay,'yyyy')"/></b>
						
					</td>
				</tr>
				
				<tr>
					<td class="align-l">
						<b>[02] Tên người nộp thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						<b>[03]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
						
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[04] Tên đại lý thuế (nếu có): </b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[05] </b>Mã số thuế:
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[04] Tên đại lý thuế (nếu có): </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[05] </b>Mã số thuế:
									</td>
								</tr>
							</xsl:if>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_02TNDN_TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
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
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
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
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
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
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL1" select="''"/>
		
	<!--start phu luc PL_01_1_HT -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_4_HT">	
		<xsl:variable name="PL01_1" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_4_HT"/>
		<xsl:call-template name="tkhaiHeader-plucTT01_4_HT">
		<xsl:with-param name="mauTKhai" select="'01-4/HT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CHỨNG TỪ HOÀN THUẾ GIÁ TRỊ GIA TĂNG CHO NGƯỜI NƯỚC NGOÀI XUẤT CẢNH'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Giấy đề nghị hoàn trả khoản thu NSNN số... ngày ... tháng... năm...)'"/>
	  </xsl:call-template>
	  
	<div class="ndungtkhai_div">
	<div class="content">
	
	<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>		
                   <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="3"><b>STT</b></td>
							<td class="align-c" colspan="3"><b>Thông tin hóa đơn</b></td>
							<td class="align-c" colspan="2"><b>Thông tin doanh nghiệp bán hàng</b></td>
						
							<td class="align-c" colspan="4"><b>Thông tin về người nước ngoài</b></td>
							
							<td class="align-c" colspan="2"><b>Thông tin hàng hóa</b></td>
							<td class="align-c" colspan="4"><b>Thông tin hoàn thuế</b></td>
							

						</tr>
						<tr>
							
							<td class="align-c" rowspan="2"><b>Ký hiệu</b></td>
							<td class="align-c" rowspan="2"><b>Số</b></td>
							<td class="align-c" rowspan="2"><b>Ngày, tháng, năm</b></td>
							
							<td class="align-c" rowspan="2"><b>Tên đơn vị bán hàng</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế</b></td>
							
							<td class="align-c" rowspan="2"><b>Họ và tên</b></td>
							<td class="align-c" colspan="3"><b>Hộ chiếu/Giấy tờ nhập xuất cảnh</b></td>
							<td class="align-c" rowspan="2"><b>Trị giá hàng chưa thuế GTGT</b></td>
							<td class="align-c" rowspan="2"><b>Thuế GTGT</b></td>
							
							<td class="align-c" rowspan="2"><b>Tên cơ quan hải quan xác nhận</b></td>
							<td class="align-c" rowspan="2"><b>Ngày ngân hàng hoàn thuế cho người nước ngoài </b></td>
							<td class="align-c" rowspan="2"><b>Số tiền thuế GTGT ngân hàng đã ứng trước để hoàn cho người nước ngoài </b></td>
							<td class="align-c" rowspan="2"><b>Phí dịch vụ ngân hàng được hưởng</b></td>
						</tr>
						<tr>
							
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Ngày cấp</b></td>
							<td class="align-c"><b>Quốc Tịch</b></td>
							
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
							<td class="align-c">(11)</td>
							<td class="align-c">(12)</td>
							<td class="align-c">(13)</td>
							<td class="align-c">(14)</td>
							<td class="align-c">(15)</td>
							<td class="align-c">(16)</td>
						</tr>
				<xsl:for-each select="$PL01_1/BangKeChungTuHoan">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="kyHieu"/></td>
								<td class="align-l"><xsl:value-of select="soHoaDon"/></td>
								
								<td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="tenDonViBanHang"/></td>
								<td class="align-l"><xsl:value-of select="mstNguoiBan"/></td>
								<td class="align-l"><xsl:value-of select="hoVaTen"/></td>
								<td class="align-l"><xsl:value-of select="so"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ngayCap,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="ten_QuocTich"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(triGiaHangChuaThueGTGT)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueGTGT)"/></td>
								<td class="align-l"><xsl:value-of select="tenCQHQ"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ngayNHHoan,'dd/mm/yyyy')"/></td>
								
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTienThueGTGT)"/></td>
								
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(phiDichVu)"/></td>
							
	         				</tr>	
	         		</xsl:for-each>	
							<tr> 
							<td class="align-c" colspan="10"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($PL01_1/tongCongTriGiaHangChuaThueGTGT)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($PL01_1/tongCongThueGTGT)"/></b></td>
							<td/>
							<td/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($PL01_1/tongCongSoTienThueGTGT)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($PL01_1/tongCongPhiDichVu)"/></b></td>
							
							</tr>
							
							
			</table><br/>
			
			<tr>
							Tổng số tiền đề nghị hoàn trả:<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($PL01_1/tongSoTienDeNghiHoanTra)"/></b></td>
							</tr>
			<!--	<div class="align-l">Số Giấy chứng nhận doanh nghiệp khoa học và công nghệ: <xsl:value-of select="$PL_TT03/soGiayChungNhanDNKHCN"/></div>
 				<div class="align-l">ngày nộp: <xsl:value-of select="ihtkk:stringDatetime($PL_TT03/ngayCap, 'dd/mm/yyyy')"/> nơi cấp: <xsl:value-of select="$PL_TT03/noiCap"/></div>				
                 <div class="align-l">Danh mục sản phẩm hình thành từ kết quả khoa học và công nghệ đủ điều kiện được hưởng ưu đãi năm <xsl:value-of select="$PL_TT03/nam"/></div> 					
 				  
 				  <table class="tkhai_table">
 				  <tr>
							   <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Tên sản phẩm</b></td>
 				  </tr>
 				  <xsl:for-each select="$PL_TT03/DMSanPham">
									<xsl:variable name="currentRows" select='position()' />
					<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows" /></td>
							 <td class="align-l"><xsl:value-of select="tenSanPham"/></td>
					</tr>
					</xsl:for-each>
				</table>
		        <div>A. Xác định điều kiện về doanh thu để được hưởng ưu đãi:</div>
		        <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div><br/>
		         <table class="tkhai_table">
 				  <tr>
							   <td class="align-c"><b>TT</b></td>
							   <td class="align-c"><b>Chỉ tiêu</b></td>
							   <td class="align-c"><b>Số tiền</b></td>
 				  </tr>
					<tr>
							 <td class="align-c">1</td>
							 <td class="align-l">Doanh thu từ sản xuất, kinh doanh các sản phẩm hình thành từ kết quả khoa học và công nghệ</td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$PL_TT03/ctA1"/></b></td>
					</tr>
				   <tr>
							 <td class="align-c">2</td>
							 <td class="align-l">Tổng doanh thu của doanh nghiệp</td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$PL_TT03/ctA2"/></b></td>
					</tr>
				      <tr>
							 <td class="align-c">3</td>
							 <td class="align-l">Tỷ lệ về doanh thu làm căn cứ xét ưu đãi thuế (= 1/2)</td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$PL_TT03/ctA3"/></b></td>
					</tr>
				</table>
		            <div>B. Xác định số thuế TNDN được hưởng ưu đãi:</div>
		            <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div><br/>
		         <table class="tkhai_table">
 				  <tr>
							   <td class="align-c"><b>TT</b></td>
							   <td class="align-c"><b>Chỉ tiêu</b></td>
							   <td class="align-c"><b>Số tiền</b></td>
 				  </tr>
					<tr>
							 <td class="align-c">1</td>
							 <td class="align-l">Thu nhập từ sản xuất, kinh doanh các sản phẩm hình thành từ kết quả khoa học và công nghệ</td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$PL_TT03/ctB1"/></b></td>
					</tr>
				   <tr>
							 <td class="align-c">2</td>
							 <td class="align-l">Thuế TNDN được giảm 50%</td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$PL_TT03/ctB2"/></b></td>
					</tr>
				      <tr>
							 <td class="align-c">3</td>
							 <td class="align-l">Thuế TNDN được miễn</td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$PL_TT03/ctB3"/></b></td>
					</tr>
				</table>-->
	</div>	
   </div>
	 <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  
<xsl:call-template name="tkhaiFooter_02TNDN_TT80">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>
<br/><br/><br/>
</xsl:if>
	</xsl:template>		
</xsl:stylesheet>
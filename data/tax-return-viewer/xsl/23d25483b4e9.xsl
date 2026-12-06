<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguPhuLuc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="tenPL_"/>
		<xsl:param name="ghiChuPL_"/>
		<xsl:param name="ghiChuPL1_"/>
		<tr>
			<td class="align-c" colspan="3" style="width:80%">
				<b>PHỤ LỤC</b>
			</td>
			<td style="width:15%" rowSpan="2">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>(<i>
							<xsl:value-of select="$moTaBieuMau_"/>
						</i>)
                    </div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="bketitle" colspan="3">
				<b>
					<xsl:value-of select="$tenPL_"/>
				</b>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL_"/>
				</i>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL1_"/>
				</i>
			</td>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_pluc_01_2_CNKD_TT40">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="$tenPL"/>
					<xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='Y'">
							<b>[01]</b> Kỳ tính thuế: <b>[01a] </b> <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/> (từ tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/>  đến tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>)   
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='M'">
							<b>[01]</b> Kỳ tính thuế: <b>[01b] </b> <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='Q'">
							<b>[01]</b> Kỳ tính thuế: <b>[01c] </b> <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>   (từ tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/>  đến tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>)
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy='D'">
							<b>[01]</b> Kỳ tính thuế: <b>[01d] </b> Lần phát sinh:  <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<br/>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<b>[04] Tên người nộp thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l"><b>[05] </b>Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
	<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 40/2021/TT-BTC ngày 01/6/2021 của Bộ trưởng Bộ Tài Chính)'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
			
		<!-- Phụ lục 01-2/BK_HDKD -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_2_BK_HDKD">	
		<xsl:variable name="pl02" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_01_2_BK_HDKD"/>
			<xsl:call-template name="tkhaiHeader_pluc_01_2_CNKD_TT40">
		<xsl:with-param name="mauTKhai" select="'01-2/BK-HĐKD'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ HOẠT ĐỘNG KINH DOANH TRONG KỲ CỦA HỘ KINH DOANH, CÁ NHÂN KINH DOANH'"/>
		<xsl:with-param name="ghiChuPL" select="' (Kèm theo Tờ khai 01/CNKD áp dụng đối với hộ kinh doanh, cá nhân kinh doanh nộp thuế theo phương pháp kê khai)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
				<br/>
				<div> <b>I. VẬT LIỆU, DỤNG CỤ, SẢN PHẨM, HÀNG HOÁ</b> </div>	
				<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div> 
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>Vật liệu, dụng cụ, sản phẩm, hàng hóa/ Nhóm hàng hóa</b></td>
							<td class="align-c" rowspan="2"><b>Đơn vị tính của vật liệu, dụng cụ, sản phẩm, hàng hoá</b></td>
							<td class="align-c" colspan="2"><b>Số dư đầu kỳ</b></td>
							<td class="align-c" colspan="2"><b>Nhập trong kỳ</b></td>
							<td class="align-c" colspan="2"><b>Xuất trong kỳ</b></td>
							<td class="align-c" colspan="2"><b>Tồn cuối kỳ</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Thành tiền</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Thành tiền</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Thành tiền</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Thành tiền</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>[06]</b></td>
							<td class="align-c"><b>[07]</b></td>
							<td class="align-c"><b>[08]</b></td>
							<td class="align-c"><b>[09]</b></td>
							<td class="align-c"><b>[10]</b></td>
							<td class="align-c"><b>[11]</b></td>
							<td class="align-c"><b>[12]</b></td>
							<td class="align-c"><b>[13]</b></td>
							<td class="align-c"><b>[14]</b></td>
							<td class="align-c"><b>[15]</b></td>
						</tr>
						<xsl:for-each select="$pl02/VlieuDcuSPHH/BKeVLDCSPHH/CTietHKDCNKD">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<!--<td class="align-c"><xsl:value-of select="$currentRows"/></td>-->
								<td><xsl:value-of select="ct06"/></td>
								<td class="align-c"><xsl:value-of select="ct07"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct08)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct09)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct11)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct13)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15)"/></td>
	         				</tr>	
	         		</xsl:for-each>	
	         		<tr>
						<td class="align-c" colspan="2"><b>Tổng cộng</b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/VlieuDcuSPHH/BKeVLDCSPHH/ct16)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/VlieuDcuSPHH/BKeVLDCSPHH/ct17)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/VlieuDcuSPHH/BKeVLDCSPHH/ct18)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/VlieuDcuSPHH/BKeVLDCSPHH/ct19)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/VlieuDcuSPHH/BKeVLDCSPHH/ct20)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/VlieuDcuSPHH/BKeVLDCSPHH/ct21)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/VlieuDcuSPHH/BKeVLDCSPHH/ct22)"/></b></td>
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/VlieuDcuSPHH/BKeVLDCSPHH/ct23)"/></b></td>
					</tr>
					<br/>
					</table>
					<div> <b>II. CHI PHÍ QUẢN LÝ</b> </div>	
				<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div> 
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="1"><b>Chỉ tiêu</b></td>
							<td class="align-c" rowspan="1"><b>Mã chỉ tiêu</b></td>
							<td class="align-c" colspan="1"><b>Số tiền</b></td>
						</tr>
						<xsl:for-each select="$pl02/ChiPhiQL">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<!--<td class="align-c"><xsl:value-of select="$currentRows"/></td>-->
								<td class="align-l" colspan="1"><b>Chi phí nhân công</b></td>
								<td class="align-c" colspan="1"><b>[24]</b></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct24)"/></td>
							</tr>
							<tr>
								<td class="align-l" colspan="1"><b>Chi phí điện</b></td>
								<td class="align-c" colspan="1"><b>[25]</b></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct25)"/></td>
							</tr>
							<tr>
								<td class="align-l" colspan="1"><b>Chi phí nước</b></td>
								<td class="align-c" colspan="1"><b>[26]</b></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct26)"/></td>
							</tr>
							<tr>
								<td class="align-l" colspan="1"><b>Chi phí viễn thông</b></td>
								<td class="align-c" colspan="1"><b>[27]</b></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct27)"/></td>
							</tr>
							<tr>
								<td class="align-l" colspan="1"><b>Chi phí thuê  kho bãi, mặt bằng kinh doanh</b></td>
								<td class="align-c" colspan="1"><b>[28]</b></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct28)"/></td>
							</tr>
							<tr>
								<td class="align-l" colspan="1"><b>Chi phí quản lý (chi phí văn phòng phẩm, công cụ, dụng cụ,…)</b></td>
								<td class="align-c" colspan="1"><b>[29]</b></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct29)"/></td>
							</tr>
							<tr>
								<td class="align-l" colspan="1"><b>Chi phí khác (hội nghị, công tác phí, thanh lý, nhượng bán tài sản cố định, thuê ngoài khác,…)</b></td>
								<td class="align-c" colspan="1"><b>[30]</b></td>
	         					<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct30)"/></td>
	         				</tr>
							<tr>
								<td class="align-l" colspan="1"><b>Tổng cộng</b></td>
								<td class="align-c" colspan="1"><b>[31]</b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/ChiPhiQL/ct31)"/></b></td>
							</tr>
	         		</xsl:for-each>	
					
					</table>
	<xsl:call-template name="tkhaiFooter"/>
	</div>		
			</div>

</xsl:if>
		<!-- Kết thúc PL 01-2/BK-HDKD -->
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</xsl:template>		
</xsl:stylesheet>
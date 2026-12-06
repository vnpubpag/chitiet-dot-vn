<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_KTCN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:75%;text-align:center"/>
					<td style="width:25% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table><br/>
			<table>
				<tr>
					<td style="width:50%;text-align:center">
							<b><xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
							<br/>────────────<br/>
					</td>
					<td style="width:50%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>────────────<br/>
					</td>
				</tr>
				<tr>
					<td style="width:50%;text-align:center">
						<xsl:if test="$tkchinh/SoDeNghiKTCN">									
                            Số: <xsl:value-of select="$tkchinh/SoDeNghiKTCN"/>
						</xsl:if>
					</td>
					<td style="width:50%;text-align:center">
							<i>
								Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/>								
                                tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm 
                                <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/>
							</i>
					</td>
				</tr>
			</table>
		</div><br/>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_KTCN">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<div class="footer_div">
			<table>
				<tr>
					<td style="width:50%;text-align:center"/>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td style="width:50%;text-align:center">
						<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
						<br/>
						<i>Ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td style="width:50%;text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					<td style="width:50%;text-align:center"/>
					<td style="width:50%;text-align:center">
					<br/>
					<br/>					
						<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
			<br/>
			<div style="padding-top: 6pt">          <b>Hướng dẫn lập mẫu số 01/KTCN:</b></div>
			<div style="padding-top: 6pt">          <b>Trường hợp 1:</b></div>
			<div>          (1) Thời hạn đơn vị A phải thanh toán theo hợp đồng là ngày 15/01.</div>
			<div>          (2) Hạn nộp thuế là ngày 20/01.</div>
			<div>          (3) Không tính tiền chậm nộp từ ngày 21/01 đến ngày được đơn vị A thanh toán.</div>
			<div style="padding-top: 6pt">          <b>Trường hợp 2:</b></div>
			<div>          (1) Thời hạn đơn vị A phải thanh toán theo hợp đồng là ngày 15/01.</div>
			<div>          (2) Hạn nộp thuế là ngày 20/01.</div>
			<div>          (3) Không tính tiền chậm nộp từ ngày 25/01 đến ngày được đơn vị A thanh toán.</div>
		
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
			<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>
			<xsl:call-template name="tkhaiHeader_01_KTCN">
				<xsl:with-param name="mauTKhai" select="'01/KTCN'"/>
				<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			</xsl:call-template>
	    
		<div style="width:90%;padding-top: 6pt;text-align:center">Kính gửi: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/></div><br/>
		
		<div style="padding-top: 6pt;text-align:justify">          <xsl:value-of select="$ttkthue/NNT/tenNNT"/>, 
		mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>, địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>, <xsl:value-of select="$ttkthue/NNT/tenXaNNT"/>, 
		<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/> đã cung cấp hàng hóa, 
		dịch vụ cho <xsl:value-of select="$tkchinh/ten_DonViSuDungVonNSNN"/> là đơn vị sử dụng vốn NSNN theo hợp đồng số: <xsl:value-of select="$tkchinh/so_HopDong"/>, 
		ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_HopDong,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_HopDong,'mm')"/> 
		năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_HopDong,'yyyy')"/>, trong đó:</div>
		
		<div style="padding-top: 6pt">          1. Giá trị hợp đồng</div>
		
		<div style="padding-top: 4pt">          - Giá trị hợp đồng được thanh toán từ nguồn vốn NSNN: <xsl:value-of select="ihtkk:formatNumber($tkchinh/gia_TriHopDongNguonNSNN)"/> đồng.</div>
		
		<div style="padding-top: 4pt">          - Giá trị hợp đồng được thanh toán từ nguồn ngoài NSNN: <xsl:value-of select="ihtkk:formatNumber($tkchinh/gia_TriHopDongNguonNgoaiNSNN)"/> đồng. </div>
		
		<div style="padding-top: 6pt">          2. <xsl:value-of select="$tkchinh/ten_DonViSuDungVonNSNN"/>  đã thanh toán cho <xsl:value-of select="$ttkthue/NNT/tenNNT"/> 
		số tiền là: <xsl:value-of select="ihtkk:formatNumber($tkchinh/tong_TienDaThanhToan)"/> đồng, trong đó:</div>
		
		<div style="padding-top: 4pt">          - Số tiền được thanh toán từ nguồn vốn NSNN: <xsl:value-of select="ihtkk:formatNumber($tkchinh/so_TienDaTTNguonNSNN)"/> đồng.</div>
		
		<div style="padding-top: 4pt">          - Số tiền được thanh toán từ nguồn ngoài NSNN: <xsl:value-of select="ihtkk:formatNumber($tkchinh/so_TienDaTTNguonNgoaiNSNN)"/> đồng.</div>
		
		<div style="padding-top: 6pt">          3. Số tiền <xsl:value-of select="$tkchinh/ten_DonViSuDungVonNSNN"/> chưa thanh toán 
		cho <xsl:value-of select="$ttkthue/NNT/tenNNT"/> từ nguồn vốn NSNN là: <xsl:value-of select="ihtkk:formatNumber($tkchinh/so_TienChuaTTNguonNSNN)"/> đồng.</div>
		
		<div style="padding-top: 6pt">          4. Thời hạn <xsl:value-of select="$tkchinh/ten_DonViSuDungVonNSNN"/>  phải thanh toán theo hợp đồng là 
		ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_ThanhToan,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_ThanhToan,'mm')"/> 
		năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_ThanhToan,'yyyy')"/> (1)</div>
		
		<div style="padding-top: 6pt;text-align:justify">          5. <xsl:value-of select="$ttkthue/NNT/tenNNT"/> đề nghị <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/> không tính tiền chậm nộp theo quy định tại 
		Điều 22 Thông tư số 80/2021/TT-BTC ngày 29 tháng 09 năm 2021 của Bộ trưởng Bộ Tài chính đối với số thuế thuộc:</div>

		<div class="ndungtkhai_div">
            <div class="content">
               <div class="align-r">Đơn vị tiền: Đồng Việt Nam</div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"> <b>STT</b></td>
						<td class="align-c"><b>Loại</b></td>
						<td class="align-c"><b>Tờ khai</b></td>
						<td class="align-c"><b>Loại kỳ tính thuế</b></td>
						<td class="align-c"><b>Kỳ tính thuế</b></td>
						<td class="align-c"><b>Số quyết định</b></td>
						<td class="align-c"><b>Ngày quyết định</b></td>
						<td class="align-c"><b>Số tiền</b></td>
						<td class="align-c"><b>Hạn nộp (2)</b></td>
						<td class="align-c"><b>Không tính tiền chậm nộp từ ngày</b></td>
						<td class="align-c"><b>Không tính tiền chậm nộp đến ngày (3)</b></td>
					</tr>				
					<xsl:for-each select="$tkchinh/soThueDeNghiKTCN/CTietSoThueDeNghiKTCN">
						<xsl:variable name="currentRows1" select="position()"/>																
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
							<td class="align-l"><xsl:value-of select="ten_Loai"/></td>
							<td class="align-j"><xsl:value-of select="ten_ToKhai"/></td>
							<td class="align-l"><xsl:value-of select="ten_LoaiKyTinhThue"/></td>
							<td class="align-c"><xsl:value-of select="ky_TinhThue"/></td>
							<td class="align-c"><xsl:value-of select="so_QuyetDinh"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngay_QuyetDinh,'dd/mm/yyyy')"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_TienDeNghi)"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thoi_HanNop,'dd/mm/yyyy')"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(tu_NgayKTCN,'dd/mm/yyyy')"/></td>
							<td class="align-c"><xsl:value-of select="den_NgayKTCN"/></td>
						</tr>														 
					</xsl:for-each>
					<tr>
						<td/>
						<td colspan="6" class="align-l">Tổng cộng</td>
						<td class="align-c"><xsl:value-of select="ihtkk:formatNumber($tkchinh/soThueDeNghiKTCN/tong_SoTienDeNghi)"/></td>
						<td/>
						<td/>
					</tr>
				</table>
			 </div><br/>		
			
			<div>          6. Tài liệu gửi kèm:</div>
			
			<div><xsl:for-each select="$tkchinh/TaiLieuGuiKem/TaiLieu">
					<xsl:variable name="currentRows1" select="position()"/>																
					<div style="padding-top: 4pt;text-align:justify">          (<xsl:value-of select="$currentRows1"/>) <xsl:value-of select="tenTaiLieu"/></div>													 
				</xsl:for-each>
			</div>
		
		</div>	
		
		<div style="padding-top: 6pt;text-align:justify">          <xsl:value-of select="$ttkthue/NNT/tenNNT"/> 
		chịu trách nhiệm trước pháp luật về các thông tin nêu trên./.</div>
		
		
	<xsl:call-template name="tkhaiFooter_01_KTCN"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>
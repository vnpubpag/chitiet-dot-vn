<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="tenPL1"/>	
        <xsl:param name="ghiChuPL"/>
        
        <div class="header_div">			
            <table style="width:100%">
			
			<!-- mới -->
			<tr>
            <td class="align-c" style="width:80%">
                <b>PHỤ LỤC</b>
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
                <td class="bketitle">
					<b>
						<xsl:value-of select="$tenPL"/>
					</b>
                </td>
          </tr>
        <tr>
            <td class="bketitle">
                <b>
                    <xsl:value-of select="$tenPL1"/>
                </b>
            </td>
        </tr>
        <tr>
            <td class="align-c">
                <i>
                    <xsl:value-of select="$ghiChuPL"/>
                </i>
            </td>
        </tr>
			<!-- end -->
                <tr>
                    <td class="align-c" colspan="2">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[02] Tên người nộp thuế: </b> 
                        <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td><!--style:height="25"-->
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[03]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                <xsl:if test="$ttkthue/DLyThue">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="not($ttkthue/DLyThue)">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: </td>
                    </tr>
                </xsl:if>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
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
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
	<xsl:variable name="moTaBieuMau" select="'Mẫu số: GCN-01/QLT(Ban hành kèm theo Thông tư số 66 /2010 /TT-BTC ngày 22 tháng 4 năm 2010)'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_GCN_01_TNDN">	
			<xsl:variable name="pl01_gcn" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_GCN_01_TNDN"/>
			<xsl:call-template name="tkhaiHeader-pluc">
				<xsl:with-param name="mauTKhai" select="GCN-01/QLT"/>
				<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
				<xsl:with-param name="tenPL" select="'BÁO CÁO TRÍCH, SỬ DỤNG QUỸ KHOA HỌC VÀ CÔNG NGHỆ'"/>
				<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN năm 2013)'"/>
			</xsl:call-template>
			<div class="ndungtkhai_div">	
					<div class="content">
						<div class="align-l"><b>PHẦN A. THÔNG TIN VỀ GIÁ TRỊ GIAO DỊCH LIÊN KẾT VÀ PHƯƠNG PHÁP XÁC ĐỊNH GIÁ</b></div>
						<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						<br/>
						<table class="tkhai_table">
							<tr>
								<td class="align-c"><b>STT</b></td>
								<td class="align-c"><b>Chỉ tiêu</b></td>
								<td class="align-c" colspan="2"><b>Doanh thu, thu nhập khác </b></td>
								<td class="align-c" colspan="2"><b>Chi phí</b></td>
							</tr>
							<tr>
								<td/>
								<td/>
								<td class="align-c"><b>Giá trị</b><i>(đồng Việt Nam hoặc ngoại tệ…)</i></td>
								<td class="align-c"><b>Phương pháp xác định giá</b></td>
								<td class="align-c"><b>Giá trị</b><i>(đồng Việt Nam hoặc ngoại tệ…)</i></td>
								<td class="align-c"><b>Phương pháp xác định giá</b></td>
							</tr>
							<tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
							</tr>
							<tr>
								<td class="align-c"><b>I</b></td>
								<td class="align-l"><b>Tổng giá trị giao dịch phát sinh từ hoạt động kinh doanh</b></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThuCTI"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhiCTII"/></b></td>
								<td/>
							</tr>
							<tr>
								<td class="align-c"><b>II</b></td>
								<td class="align-l"><b>Tổng giá trị giao dịch phát sinh từ hoạt động liên kết</b></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThuCTII"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhiCTI"/></b></td>
								<td/>
							</tr>
							<tr>
								<td class="align-c"><b>1</b></td>
								<td class="align-l"><b>Hàng hoá</b></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_1"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_1"/></b></td>
								<td/>
							</tr>
							<tr>
								<td class="align-c"><b>1.1</b></td>
								<td class="align-l"><i>Hàng hoá hình thành TSCĐ</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_1_1"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_1_1"/></b></td>
								<td/>
							</tr>
							<xsl:for-each select="$pl01_gcn/TTinHHoaHThanhTSCD/hHoaHThanhTSCD">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">1.1.<xsl:value-of select="$currentRows"/></td>
										<td class="align-l"><xsl:value-of select="tenLienKet_ctII_1_1"/></td>
										<td class="align-r number"><xsl:value-of select="gtriDThu_ctII_1_1"/></td>
										<td class="align-l"><xsl:value-of select="pphapDThu_ctII_1_1"/></td>
										<td class="align-r number"><xsl:value-of select="gtriCPhi_ctII_1_1"/></td>
										<td class="align-l"><xsl:value-of select="pphapCPhi_ctII_1_1"/></td>
									</tr>
							</xsl:for-each>
							<tr>
								<td class="align-c"><b>1.2</b></td>
								<td class="align-l"><i>Hàng hoá không hình thành TSCĐ</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_1_2"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_1_2"/></b></td>
								<td/>
							</tr>
							<xsl:for-each select="$pl01_gcn/TTinHHoaKhongHThanhTSCD/hHoaKhongHThanhTSCD">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">1.1.<xsl:value-of select="$currentRows"/></td>
										<td class="align-l"><xsl:value-of select="tenLienKet_ctII_1_2"/></td>
										<td class="align-r number"><xsl:value-of select="gtriDThu_ctII_1_2"/></td>
										<td class="align-l"><xsl:value-of select="pphapDThu_ctII_1_2"/></td>
										<td class="align-r number"><xsl:value-of select="gtriCPhi_ctII_1_2"/></td>
										<td class="align-l"><xsl:value-of select="pphapCPhi_ctII_1_2"/></td>
									</tr>
							</xsl:for-each>
							<tr>
								<td class="align-c"><b>2</b></td>
								<td class="align-l"><b>Dịch vụ</b></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2"/></b></td>
								<td/>
							</tr>
							<tr>
								<td class="align-c"><b>2.1</b></td>
								<td class="align-l"><i>Nghiên cứu, phát triển</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2_1"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2_1"/></b></td>
								<td/>
							</tr>
							<xsl:for-each select="$pl01_gcn/TTinNghienCuuPhatTrien/nghienCuuPhatTrien">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">2.1.<xsl:value-of select="$currentRows"/></td>
										<td class="align-l"><xsl:value-of select="tenLienKet_ctII_2_1"/></td>
										<td class="align-r number"><xsl:value-of select="gtriDThu_ctII_2_1"/></td>
										<td class="align-l"><xsl:value-of select="pphapDThu_ctII_2_1"/></td>
										<td class="align-r number"><xsl:value-of select="gtriCPhi_ctII_2_1"/></td>
										<td class="align-l"><xsl:value-of select="pphapCPhi_ctII_2_1"/></td>
									</tr>
							</xsl:for-each>
							<tr>
								<td class="align-c"><b>2.2</b></td>
								<td class="align-l"><i>Quảng cáo, tiếp thị</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2_2"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2_2"/></b></td>
								<td/>
							</tr>
							<xsl:for-each select="$pl01_gcn/TTinQuangCaoTiepThi/quangCaoTiepThi">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">2.2.<xsl:value-of select="$currentRows"/></td>
										<td class="align-l"><xsl:value-of select="tenLienKet_ctII_2_2"/></td>
										<td class="align-r number"><xsl:value-of select="gtriDThu_ctII_2_2"/></td>
										<td class="align-l"><xsl:value-of select="pphapDThu_ctII_2_2"/></td>
										<td class="align-r number"><xsl:value-of select="gtriCPhi_ctII_2_2"/></td>
										<td class="align-l"><xsl:value-of select="pphapCPhi_ctII_2_2"/></td>
									</tr>
							</xsl:for-each>
							<tr>
								<td class="align-c"><b>2.3</b></td>
								<td class="align-l"><i>Quản lý kinh doanh và tư vấn, đào tạo</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2_3"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2_3"/></b></td>
								<td/>
							</tr>
							<xsl:for-each select="$pl01_gcn/TTinQLyKDoanhTVDT/qLyKDoanhTVDT">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">2.3.<xsl:value-of select="$currentRows"/></td>
										<td class="align-l"><xsl:value-of select="tenLienKet_ctII_2_3"/></td>
										<td class="align-r number"><xsl:value-of select="gtriDThu_ctII_2_3"/></td>
										<td class="align-l"><xsl:value-of select="pphapDThu_ctII_2_3"/></td>
										<td class="align-r number"><xsl:value-of select="gtriCPhi_ctII_2_3"/></td>
										<td class="align-l"><xsl:value-of select="pphapCPhi_ctII_2_3"/></td>
									</tr>
							</xsl:for-each>
							<tr>
								<td class="align-c"><b>2.4</b></td>
								<td class="align-l"><i>Hoạt động tài chính</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2_4"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2_4"/></b></td>
								<td/>
							</tr>
							<tr>
								<td class="align-c"><b>2.4.1</b></td>
								<td class="align-l"><i>Tiền bản quyền và các khoản tương tự</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2_4_1"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2_4_1"/></b></td>
								<td/>
							</tr>
							<xsl:for-each select="$pl01_gcn/TTinTienBanQuyen/tienBanQuyen">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">2.4.1.<xsl:value-of select="$currentRows"/></td>
										<td class="align-l"><xsl:value-of select="tenLienKet_ctII_2_4_1"/></td>
										<td class="align-r number"><xsl:value-of select="gtriDThu_ctII_2_4_1"/></td>
										<td class="align-l"><xsl:value-of select="pphapDThu_ctII_2_4_1"/></td>
										<td class="align-r number"><xsl:value-of select="gtriCPhi_ctII_2_4_1"/></td>
										<td class="align-l"><xsl:value-of select="pphapCPhi_ctII_2_4_1"/></td>
									</tr>
							</xsl:for-each>
							<tr>
								<td class="align-c">2.4.2</td>
								<td class="align-l"><i>Cho vay, đi vay</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2_4_2"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2_4_2"/></b></td>
								<td/>
							</tr>
							<xsl:for-each select="$pl01_gcn/TTinChoVayDiVay/choVayDiVay">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">2.4.1.<xsl:value-of select="$currentRows"/></td>
										<td class="align-l"><xsl:value-of select="tenLienKet_ctII_2_4_2"/></td>
										<td class="align-r number"><xsl:value-of select="gtriDThu_ctII_2_4_2"/></td>
										<td class="align-l"><xsl:value-of select="pphapDThu_ctII_2_4_2"/></td>
										<td class="align-r number"><xsl:value-of select="gtriCPhi_ctII_2_4_2"/></td>
										<td class="align-l"><xsl:value-of select="pphapCPhi_ctII_2_4_2"/></td>
									</tr>
							</xsl:for-each>
							<tr>
								<td class="align-c"><b>2.5</b></td>
								<td class="align-l"><i>Dịch vụ khác</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2_5"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2_5"/></b></td>
								<td/>
							</tr>
							<tr>
								<td class="align-c"><b>2.5.1</b></td>
								<td class="align-l"><i>Xoá nợ</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2_5_1"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2_5_1"/></b></td>
								<td/>
							</tr>
							<xsl:for-each select="$pl01_gcn/TTinXoaNo/xoaNo">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">2.5.1.<xsl:value-of select="$currentRows"/></td>
										<td class="align-l"><xsl:value-of select="tenLienKet_ctII_2_5_1"/></td>
										<td class="align-r number"><xsl:value-of select="gtriDThu_ctII_2_5_1"/></td>
										<td class="align-l"><xsl:value-of select="pphapDThu_ctII_2_5_1"/></td>
										<td class="align-r number"><xsl:value-of select="gtriCPhi_ctII_2_5_1"/></td>
										<td class="align-l"><xsl:value-of select="pphapCPhi_ctII_2_5_1"/></td>
									</tr>
							</xsl:for-each>
							<tr>
								<td class="align-c"><b>2.5.2</b></td>
								<td class="align-l"><i>Dịch vụ khác</i></td>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriDThu_ctII_2_5_2"/></b></td>
								<td/>
								<td class="align-c"><b class="number"><xsl:value-of select="$pl01_gcn/tongGTriCPhi_ctII_2_5_2"/></b></td>
								<td/>
							</tr>
							<xsl:for-each select="$pl01_gcn/TTinDichVuKhac/dichVuKhac">
									<xsl:variable name="currentRows" select="position()"/>
									<tr>
										<td class="align-c">2.4.1.<xsl:value-of select="$currentRows"/></td>
										<td class="align-l"><xsl:value-of select="tenLienKet_ctII_2_5_2"/></td>
										<td class="align-r number"><xsl:value-of select="gtriDThu_ctII_2_5_2"/></td>
										<td class="align-l"><xsl:value-of select="pphapDThu_ctII_2_5_2"/></td>
										<td class="align-r number"><xsl:value-of select="gtriCPhi_ctII_2_5_2"/></td>
										<td class="align-l"><xsl:value-of select="pphapCPhi_ctII_2_5_2"/></td>
									</tr>
							</xsl:for-each>

						</table>
						<br/>
						<div class="align-l"><b>PHẦN B. KÊ KHAI MỐI QUAN HỆ VỚI TỪNG LIÊN KẾT.</b></div>
						<br/>
						<table class="tkhai_table">
								   <tr>
									 <td class="align-c"><b>STT</b></td>
									 <td class="align-c"><b>Tên bên liên kết</b></td>
									 <td class="align-c"><b>Địa chỉ</b></td>
									 <td class="align-c"><b>Mã số thuế</b></td>
									 <td class="align-c" colspan="13"><b>Hình thức liên kết</b></td>
								  </tr>
								   <tr>
									 <td class="align-c" rowspan="2">(1)</td>
									 <td class="align-c" rowspan="2">(2)</td>
									 <td class="align-c" rowspan="2">(3)</td>
									 <td class="align-c" rowspan="2">(4)</td>
									 <td class="align-c" colspan="13">(5) bắt buộc check ít nhất một trong các hình thức bên dưới</td>   
								   </tr>
								   <tr>
								     <td class="align-c">A</td>
								     <td class="align-c">B</td>
								     <td class="align-c">C</td>
								     <td class="align-c">D</td>
								     <td class="align-c">E</td>
								     <td class="align-c">F</td>
								     <td class="align-c">G</td>
								     <td class="align-c">H</td>
								     <td class="align-c">I</td>
								     <td class="align-c">J</td>
								     <td class="align-c">K</td>
								     <td class="align-c">L</td>
								     <td class="align-c">M</td>
								   </tr>
								   <xsl:for-each select="$pl01_gcn/TTinMoiQHeVoiTungLKet/moiQHeVoiTungLKet">
									<xsl:variable name="currentRows" select="position()"/>
								   <tr>
									 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
									 <td class="align-l"><xsl:value-of select="tenLKet"/></td>
									 <td class="align-l"><xsl:value-of select="diaChiLKet"/></td>
									 <td class="align-l"><xsl:value-of select="mstLKet"/></td>									 
									 <td class="align-c">[<xsl:if test="ctA_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctB_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctC_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctD_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctE_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctF_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctG_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctH_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctI_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctJ_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctK_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctL_GCN = 'true' ">x</xsl:if>]</td>
									 <td class="align-c">[<xsl:if test="ctM_GCN = 'true' ">x</xsl:if>]</td>
									</tr>
									</xsl:for-each>
							   </table>

				</div>
			</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>				
			<xsl:call-template name="tkhaiFooter"/>
<div id="sigDiv"/>
</td>
</tr>
</table>			
		</xsl:if>
	</xsl:template>		
</xsl:stylesheet>